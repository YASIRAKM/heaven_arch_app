import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/projects/data/models/project_ledger_model.dart';
import 'package:heavens_architecture/features/projects/data/models/project_records_model.dart';
import 'package:heavens_architecture/features/projects/data/repositories/project_workspace_repository_impl.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_ledger.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/projects_fixtures.dart';
import '../../helpers/projects_mocks.dart';

void main() {
  late MockProjectsRemoteDataSource remote;
  late ProjectWorkspaceRepositoryImpl repository;

  setUp(() {
    remote = MockProjectsRemoteDataSource();
    repository = ProjectWorkspaceRepositoryImpl(remote);
  });

  test('getLedger returns the server ledger', () async {
    when(() => remote.getLedger(projectId)).thenAnswer(
      (_) async => ProjectLedgerModel.fromJson(ledgerJson()),
    );

    expect(
      await repository.getLedger(projectId: projectId),
      Right<Failure, ProjectLedger>(sampleLedger()),
    );
  });

  test('getLedger maps a from-after-to VALIDATION_ERROR', () async {
    final from = DateTime.utc(2026, 12);
    final to = DateTime.utc(2026);
    when(() => remote.getLedger(projectId, from: from, to: to)).thenThrow(
      const ServerException(
        "'from' must be on or before 'to'.",
        statusCode: 400,
        code: 'VALIDATION_ERROR',
        fields: {
          'from': ["'from' must be on or before 'to'."],
        },
      ),
    );

    final result = await repository.getLedger(
      projectId: projectId,
      from: from,
      to: to,
    );

    expect(result.getLeft().toNullable(), isA<ValidationFailure>());
  });

  test('listQuotations maps models to entities', () async {
    when(() => remote.listQuotations(projectId)).thenAnswer(
      (_) async => [ProjectQuotationModel.fromJson(quotationJson())],
    );

    final result = await repository.listQuotations(projectId);

    expect(result.getRight().toNullable()!.single.quotationNumber, 'QT-0012');
  });

  test('listBills keeps paging metadata', () async {
    when(() => remote.listBills(projectId, page: 2)).thenAnswer(
      (_) async => onePage([ProjectBillModel.fromJson(billJson())]),
    );

    final page = (await repository.listBills(
      projectId: projectId,
      page: 2,
    )).getRight().toNullable()!;

    expect(page.items.single.billNumber, 'MB-018');
    expect(page.totalCount, 1);
  });

  test('listSettlements maps FORBIDDEN for supervisors', () async {
    when(() => remote.listSettlements(projectId)).thenThrow(
      const ServerException('Forbidden.', statusCode: 403, code: 'FORBIDDEN'),
    );

    final result = await repository.listSettlements(projectId);

    expect(result.getLeft().toNullable(), isA<ForbiddenFailure>());
  });

  test('getSettlementPreview returns the unsaved preview', () async {
    when(() => remote.getSettlementPreview(projectId)).thenAnswer(
      (_) async => ProjectSettlementModel.fromJson(settlementJson(id: null)),
    );

    final result = await repository.getSettlementPreview(projectId);

    expect(result.getRight().toNullable()!.id, isNull);
  });

  test('maps a RATE_LIMITED answer', () async {
    when(() => remote.listQuotations(projectId)).thenThrow(
      const ServerException(
        'Slow down.',
        statusCode: 429,
        code: 'RATE_LIMITED',
      ),
    );

    final result = await repository.listQuotations(projectId);

    expect(result.getLeft().toNullable(), isA<RateLimitedFailure>());
  });
}
