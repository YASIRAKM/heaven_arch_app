import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';
import 'package:heavens_architecture/features/settlement/domain/usecases/finalize_settlement.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/settlement_domain_fixtures.dart';
import '../../helpers/settlement_mocks.dart';

void main() {
  late MockSettlementRepository repository;
  final key = IdempotencyKey('intent-1');

  setUp(() => repository = MockSettlementRepository());

  test('delegates with the key and returns the finalized snapshot', () async {
    final expected = Right<Failure, Settlement>(sampleFinalized());
    when(
      () => repository.finalize(settlementId: settlementId, key: key),
    ).thenAnswer((_) async => expected);

    final result = await FinalizeSettlement(
      repository,
    )(FinalizeSettlementParams(settlementId: settlementId, key: key));

    expect(result, expected);
  });

  test('returns INVALID_STATE unchanged', () async {
    const expected = Left<Failure, Settlement>(
      Failure.invalidState(
        message: 'A superseded settlement cannot be finalized.',
        code: 'INVALID_STATE',
      ),
    );
    when(
      () => repository.finalize(settlementId: settlementId, key: key),
    ).thenAnswer((_) async => expected);

    final result = await FinalizeSettlement(
      repository,
    )(FinalizeSettlementParams(settlementId: settlementId, key: key));

    expect(result, expected);
  });
}
