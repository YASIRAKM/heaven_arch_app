import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cash_account.dart';
import 'package:heavens_architecture/features/cashbook/domain/usecases/update_cash_account.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/cashbook_domain_fixtures.dart';
import '../../helpers/cashbook_mocks.dart';

void main() {
  late MockCashAccountsRepository repository;

  setUpAll(() => registerFallbackValue(sampleAccountDraft()));
  setUp(() => repository = MockCashAccountsRepository());

  test('delegates with the account id and returns its result', () async {
    const failure = Failure.conflict(
      message: "An account named 'Bank' already exists.",
      code: 'DUPLICATE_RECORD',
    );
    when(
      () => repository.updateAccount(
        accountId: bankAccountId,
        draft: sampleAccountDraft(name: 'Bank'),
      ),
    ).thenAnswer((_) async => const Left<Failure, CashAccount>(failure));

    final result = await UpdateCashAccount(repository)(
      UpdateCashAccountParams(
        accountId: bankAccountId,
        draft: sampleAccountDraft(name: 'Bank'),
      ),
    );

    expect(result, const Left<Failure, CashAccount>(failure));
  });

  test('rejects a name over 100 characters before the API', () async {
    final result = await UpdateCashAccount(repository)(
      UpdateCashAccountParams(
        accountId: bankAccountId,
        draft: sampleAccountDraft(name: 'x' * 101),
      ),
    );

    expect(result.getLeft().toNullable(), isA<ValidationFailure>());
    verifyNever(
      () => repository.updateAccount(
        accountId: any(named: 'accountId'),
        draft: any(named: 'draft'),
      ),
    );
  });
}
