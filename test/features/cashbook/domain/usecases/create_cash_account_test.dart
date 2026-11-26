import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cash_account.dart';
import 'package:heavens_architecture/features/cashbook/domain/usecases/create_cash_account.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/cashbook_domain_fixtures.dart';
import '../../helpers/cashbook_mocks.dart';

void main() {
  late MockCashAccountsRepository repository;

  setUpAll(() => registerFallbackValue(sampleAccountDraft()));
  setUp(() => repository = MockCashAccountsRepository());

  test('delegates a valid draft and returns the repository result', () async {
    final expected = Right<Failure, CashAccount>(sampleCashAccount());
    when(
      () => repository.createAccount(sampleAccountDraft()),
    ).thenAnswer((_) async => expected);

    final result = await CreateCashAccount(repository)(sampleAccountDraft());

    expect(result, expected);
  });

  test('returns a name ValidationFailure without calling the API', () async {
    final result = await CreateCashAccount(
      repository,
    )(sampleAccountDraft(name: '  '));

    final failure = result.getLeft().toNullable();
    expect(failure, isA<ValidationFailure>());
    expect((failure! as ValidationFailure).fields.keys, contains('name'));
    verifyNever(() => repository.createAccount(any()));
  });
}
