import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';

/// An approved quotation or variation included in a settlement
/// (API `QuotationSummaryDto`).
@immutable
final class SettlementQuotationViewData {
  const SettlementQuotationViewData({
    required this.id,
    required this.quotationNumber,
    required this.version,
    required this.isVariation,
    required this.title,
    required this.quotationDate,
    required this.statusLabel,
    required this.grandTotal,
  });

  final String id;
  final String quotationNumber;
  final int version;

  /// API kind `Additional`; `Initial` otherwise.
  final bool isVariation;
  final String title;

  /// Date-only.
  final DateTime quotationDate;

  /// Approved or Superseded, as the server sends it.
  final String statusLabel;
  final Decimal grandTotal;
}
