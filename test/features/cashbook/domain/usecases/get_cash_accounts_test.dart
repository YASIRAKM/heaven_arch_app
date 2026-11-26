import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cash_account.dart';
import 'package:heavens_architecture/features/cashbook/domain/usecases/get_cash_accounts.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/cashbook_domain_fixtures.dart';
import '../../helpers/cashbook_mocks.dart';

void main() {
  late MockCashAccountsRepository repository;

  setUp(() => repository = MockCashAccountsRepository());

  test('returns the repository accounts unchanged', () async {
    final expected = Right<Failure, List<CashAccount>>([sampleCashAccount()]);
    when(repository.listAccounts).thenAnswer((_) async => expected);

    final result = await GetCashAccounts(repository)(const NoParams());

    expect(result, expected);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.forbidden(message: 'Forbidden');
    when(
      repository.listAccounts,
    ).thenAnswer((_) async => const Left<Failure, List<CashAccount>>(failure));

    final result = await GetCashAccounts(repository)(const NoParams());

    expect(result, const Left<Failure, List<CashAccount>>(failure));
  });
}
