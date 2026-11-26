import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_cash_account.dart';

/// The accounts a vendor payment can be made from (`GET /cash-accounts`,
/// Owner and Administrator).
// ignore: one_member_abstracts, a read-only seam kept apart from VendorsRepository (interface segregation).
abstract interface class VendorCashAccountsRepository {
  FutureEither<List<VendorCashAccount>> getCashAccounts();
}
