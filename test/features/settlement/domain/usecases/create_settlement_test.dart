import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';
import 'package:heavens_architecture/features/settlement/domain/usecases/create_settlement.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/settlement_domain_fixtures.dart';
import '../../helpers/settlement_mocks.dart';

void main() {
  late MockSettlementRepository repository;

  setUpAll(() => registerFallbackValue(const CreateSettlementDraft()));
  setUp(() => repository = MockSettlementRepository());

  test('delegates and returns the saved draft', () async {
    const draft = CreateSettlementDraft(notes: 'Final');
    final expected = Right<Failure, Settlement>(sampleDraft());
    when(
      () => repository.create(projectId: projectId, draft: draft),
    ).thenAnswer((_) async => expected);

    final result = await CreateSettlement(
      repository,
    )(const CreateSettlementParams(projectId: projectId, draft: draft));

    expect(result, expected);
  });

  test('returns PROJECT_CLOSED from the repository unchanged', () async {
    const expected = Left<Failure, Settlement>(
      Failure.invalidState(message: 'Closed', code: 'PROJECT_CLOSED'),
    );
    when(
      () => repository.create(
        projectId: projectId,
        draft: const CreateSettlementDraft(),
      ),
    ).thenAnswer((_) async => expected);

    final result = await CreateSettlement(repository)(
      const CreateSettlementParams(
        projectId: projectId,
        draft: CreateSettlementDraft(),
      ),
    );

    expect(result, expected);
  });

  test('rejects notes over 2000 characters before the API', () async {
    final result = await CreateSettlement(repository)(
      CreateSettlementParams(
        projectId: projectId,
        draft: CreateSettlementDraft(notes: 'x' * 2001),
      ),
    );

    final failure = result.getLeft().toNullable()! as ValidationFailure;
    expect(failure.fields.keys, ['notes']);
    verifyNever(
      () => repository.create(
        projectId: any(named: 'projectId'),
        draft: any(named: 'draft'),
      ),
    );
  });
}
