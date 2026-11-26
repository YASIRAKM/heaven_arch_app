import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';
import 'package:heavens_architecture/features/settlement/domain/usecases/get_settlement.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/settlement_domain_fixtures.dart';
import '../../helpers/settlement_mocks.dart';

void main() {
  late MockSettlementRepository repository;

  setUp(() => repository = MockSettlementRepository());

  test('returns the repository settlement unchanged', () async {
    final expected = Right<Failure, Settlement>(sampleDraft());
    when(
      () => repository.get(settlementId),
    ).thenAnswer((_) async => expected);

    expect(await GetSettlement(repository)(settlementId), expected);
  });

  test('returns not found unchanged', () async {
    const expected = Left<Failure, Settlement>(
      Failure.notFound(message: 'Missing'),
    );
    when(
      () => repository.get(settlementId),
    ).thenAnswer((_) async => expected);

    expect(await GetSettlement(repository)(settlementId), expected);
  });
}
