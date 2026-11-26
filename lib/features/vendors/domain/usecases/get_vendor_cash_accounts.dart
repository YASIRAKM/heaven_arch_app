import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_cash_account.dart';
import 'package:heavens_architecture/features/vendors/domain/repositories/vendor_cash_accounts_repository.dart';

/// The accounts a vendor can be paid from: active ones only, in server
/// order (default first). The server rejects an inactive account with
/// `NOT_FOUND` (`BusinessContext.ResolveAccountAsync`).
final class GetVendorCashAccounts
    implements UseCase<List<VendorCashAccount>, NoParams> {
  const GetVendorCashAccounts(this._repository);

  final VendorCashAccountsRepository _repository;

  @override
  FutureEither<List<VendorCashAccount>> call(NoParams params) async =>
      (await _repository.getCashAccounts()).map(
        (accounts) => [
          for (final account in accounts)
            if (account.isActive) account,
        ],
      );
}
