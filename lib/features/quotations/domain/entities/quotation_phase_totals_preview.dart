import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'quotation_phase_totals_preview.freezed.dart';

/// Preview subtotals of one draft phase. Not authoritative.
@freezed
abstract class QuotationPhaseTotalsPreview with _$QuotationPhaseTotalsPreview {
  const factory QuotationPhaseTotalsPreview({
    required Decimal laborSubtotal,
    required Decimal materialSubtotal,
    required Decimal subtotal,
  }) = _QuotationPhaseTotalsPreview;
}
