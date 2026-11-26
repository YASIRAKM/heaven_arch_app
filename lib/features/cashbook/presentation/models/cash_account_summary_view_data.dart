import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_account_kind_view.dart';

/// One account's figures for the selected period
/// (API `CashbookAccountSummaryDto`).
@immutable
final class CashAccountSummaryViewData {
  const CashAccountSummaryViewData({
    required this.accountId,
    required this.name,
    required this.kind,
    required this.opening,
    required this.inflows,
    required this.outflows,
    required this.closing,
  });

  final String accountId;
  final String name;
  final CashAccountKindView kind;
  final Decimal opening;
  final Decimal inflows;
  final Decimal outflows;
  final Decimal closing;
}
