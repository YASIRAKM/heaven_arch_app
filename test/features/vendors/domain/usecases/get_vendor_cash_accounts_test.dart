import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_cash_account.dart';
import 'package:heavens_architecture/features/vendors/domain/repositories/vendor_cash_accounts_repository.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/get_vendor_cash_accounts.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/vendor_fixtures.dart';

class _MockRepository extends Mock implements VendorCashAccountsRepository {}

void main() {
  late _MockRepository repository;

  setUp(() => repository = _MockRepository());

  test('keeps only active accounts, in server order', () async {
    final cash = sampleCashAccount(id: 'cash', name: 'Cash in hand');
    final closed = sampleCashAccount(id: 'old', isActive: false);
    final bank = sampleCashAccount(id: 'bank', isDefault: false);
    when(
      () => repository.getCashAccounts(),
    ).thenAnswer((_) async => Right([cash, closed, bank]));

    final result = await GetVendorCashAccounts(repository)(const NoParams());

    expect(result.getRight().toNullable(), [cash, bank]);
  });

  test('returns the failure unchanged', () async {
    const forbidden = Failure.forbidden(message: 'Forbidden');
    when(
      () => repository.getCashAccounts(),
    ).thenAnswer((_) async => const Left(forbidden));

    final result = await GetVendorCashAccounts(repository)(const NoParams());

    expect(result, const Left<Failure, List<VendorCashAccount>>(forbidden));
  });
}
