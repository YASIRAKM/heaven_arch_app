import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/settlement/data/models/settlement_model.dart';
import 'package:heavens_architecture/features/settlement/data/repositories/settlement_repository_impl.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/settlement_domain_fixtures.dart';
import '../../helpers/settlement_mocks.dart';

void main() {
  late MockSettlementRemoteDataSource remote;
  late SettlementRepositoryImpl repository;
  final key = IdempotencyKey('intent-1');

  setUpAll(() {
    registerFallbackValue(
      const CreateSettlementRequestModel(CreateSettlementDraft()),
    );
    registerFallbackValue(key);
  });

  setUp(() {
    remote = MockSettlementRemoteDataSource();
    repository = SettlementRepositoryImpl(remote);
  });

  test('getPreview returns the entity', () async {
    when(
      () => remote.getPreview(projectId),
    ).thenAnswer((_) async => SettlementModel(samplePreview()));

    final result = await repository.getPreview(projectId);

    expect(result.getRight().toNullable(), samplePreview());
  });

  test('listForProject maps FORBIDDEN', () async {
    when(() => remote.listForProject(projectId)).thenThrow(
      const ServerException('No', statusCode: 403, code: 'FORBIDDEN'),
    );

    final result = await repository.listForProject(projectId);

    expect(result.getLeft().toNullable(), isA<ForbiddenFailure>());
  });

  test('create maps PROJECT_CLOSED to InvalidStateFailure', () async {
    when(() => remote.create(projectId, any())).thenThrow(
      const ServerException(
        'Project is closed',
        statusCode: 409,
        code: 'PROJECT_CLOSED',
      ),
    );

    final result = await repository.create(
      projectId: projectId,
      draft: const CreateSettlementDraft(),
    );

    expect(result.getLeft().toNullable(), isA<InvalidStateFailure>());
  });

  test('get maps NOT_FOUND', () async {
    when(() => remote.get(settlementId)).thenThrow(
      const ServerException('Missing', statusCode: 404, code: 'NOT_FOUND'),
    );

    final result = await repository.get(settlementId);

    expect(result.getLeft().toNullable(), isA<NotFoundFailure>());
  });

  test('finalize passes the key and returns the snapshot', () async {
    when(
      () => remote.finalize(settlementId, key),
    ).thenAnswer((_) async => SettlementModel(sampleFinalized()));

    final result = await repository.finalize(
      settlementId: settlementId,
      key: key,
    );

    expect(result.getRight().toNullable(), sampleFinalized());
  });

  test('finalize maps IDEMPOTENCY_CONFLICT and network errors', () async {
    when(() => remote.finalize(settlementId, key)).thenThrow(
      const ServerException(
        'Key reused',
        statusCode: 409,
        code: 'IDEMPOTENCY_CONFLICT',
      ),
    );
    final conflict = await repository.finalize(
      settlementId: settlementId,
      key: key,
    );
    when(
      () => remote.finalize(settlementId, key),
    ).thenThrow(const NetworkException('Offline'));
    final offline = await repository.finalize(
      settlementId: settlementId,
      key: key,
    );

    expect(conflict.getLeft().toNullable(), isA<ConflictFailure>());
    expect(offline.getLeft().toNullable(), isA<NetworkFailure>());
  });
}
