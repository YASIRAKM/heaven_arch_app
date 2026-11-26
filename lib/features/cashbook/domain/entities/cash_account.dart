import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_enums.dart';

part 'cash_account.freezed.dart';

/// A cash, bank or UPI account (`CashAccountDto`). [currentBalance] is the
/// server's opening balance plus every movement; the app never recomputes it.
@freezed
abstract class CashAccount with _$CashAccount {
  const factory CashAccount({
    required String id,
    required String name,
    required CashAccountType type,
    required Decimal openingBalance,
    required DateTime openingDate,
    required bool isDefault,
    required bool isActive,
    required Decimal currentBalance,
  }) = _CashAccount;
}

/// The writable fields of a cash account (`CashAccountRequest`).
@freezed
abstract class CashAccountDraft with _$CashAccountDraft {
  const factory CashAccountDraft({
    required String name,
    required CashAccountType type,
    required Decimal openingBalance,
    required DateTime openingDate,
    required bool isDefault,
    required bool isActive,
  }) = _CashAccountDraft;
}
