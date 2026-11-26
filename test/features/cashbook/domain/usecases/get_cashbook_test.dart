import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_inputs.dart';
import 'package:heavens_architecture/features/cashbook/domain/usecases/get_cashbook.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/cashbook_domain_fixtures.dart';
import '../../helpers/cashbook_mocks.dart';

void main() {
  late MockCashbookRepository repository;

  setUpAll(() => registerFallbackValue(const CashbookPeriod()));
  setUp(() => repository = MockCashbookRepository());

  test('returns the repository cashbook unchanged', () async {
    final period = CashbookPeriod(
      from: DateTime.utc(2026, 10),
      to: DateTime.utc(2026, 12, 31),
    );
    final expected = Right<Failure, Cashbook>(sampleCashbook());
    when(
      () => repository.getCashbook(period),
    ).thenAnswer((_) async => expected);

    expect(await GetCashbook(repository)(period), expected);
  });

  test('passes server defaults through when no dates are set', () async {
    final expected = Right<Failure, Cashbook>(sampleCashbook());
    when(
      () => repository.getCashbook(const CashbookPeriod()),
    ).thenAnswer((_) async => expected);

    expect(await GetCashbook(repository)(const CashbookPeriod()), expected);
  });

  test('rejects from after to without calling the API', () async {
    final result = await GetCashbook(repository)(
      CashbookPeriod(from: DateTime.utc(2026, 11), to: DateTime.utc(2026, 10)),
    );

    final failure = result.getLeft().toNullable()! as ValidationFailure;
    expect(failure.fields.keys, ['from']);
    verifyNever(() => repository.getCashbook(any()));
  });
}
