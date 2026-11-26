import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_account_summary_view_data.dart';

/// The period totals of the cashbook (API `CashbookDto` without entries).
/// Every figure is the server's; the View never adds them up.
@immutable
final class CashbookSummaryViewData {
  const CashbookSummaryViewData({
    required this.from,
    required this.to,
    required this.opening,
    required this.inflows,
    required this.outflows,
    required this.closing,
    required this.rule,
    this.accounts = const [],
  });

  /// Date-only, inclusive.
  final DateTime from;

  /// Date-only, inclusive.
  final DateTime to;
  final Decimal opening;
  final Decimal inflows;
  final Decimal outflows;
  final Decimal closing;

  /// The server's statement of the arithmetic (`CashbookService.CashRule`).
  final String rule;
  final List<CashAccountSummaryViewData> accounts;
}
