import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_enums.dart';

part 'vendor_cash_account.freezed.dart';

/// A cash, bank or UPI account a vendor payment can be made from: the
/// fields of `CashAccountDto` the payment form needs. Kept in this feature
/// because a feature may not use another feature's data layer.
@freezed
abstract class VendorCashAccount with _$VendorCashAccount {
  const factory VendorCashAccount({
    required String id,
    required String name,
    required CashAccountType type,

    /// The server pays from this account when none is chosen.
    required bool isDefault,

    /// Only active accounts are accepted (`BusinessContext.ResolveAccountAsync`).
    required bool isActive,
  }) = _VendorCashAccount;
}
