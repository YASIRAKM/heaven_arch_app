import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_account_kind_view.dart';

/// A cash, bank or UPI account (API `CashAccountDto`).
@immutable
final class CashAccountViewData {
  const CashAccountViewData({
    required this.id,
    required this.name,
    required this.kind,
    required this.openingBalance,
    required this.openingDate,
    required this.currentBalance,
    required this.isDefault,
    required this.isActive,
  });

  final String id;
  final String name;
  final CashAccountKindView kind;
  final Decimal openingBalance;

  /// Date-only.
  final DateTime openingDate;

  /// Calculated by the server: opening balance plus every movement.
  final Decimal currentBalance;
  final bool isDefault;
  final bool isActive;
}
