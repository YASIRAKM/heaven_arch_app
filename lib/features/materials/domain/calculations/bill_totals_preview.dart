import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'bill_totals_preview.freezed.dart';

/// Totals of a bill while it is being edited. A preview only: the server
/// calculates the saved figures, and the screen shows those once saved.
@freezed
abstract class BillTotalsPreview with _$BillTotalsPreview {
  const factory BillTotalsPreview({
    required List<Decimal> lineAmounts,
    required Decimal grossAmount,
    required Decimal returnTotal,
    required Decimal freight,
    required Decimal loading,
    required Decimal otherCharges,
    required Decimal otherAdjustment,
    required Decimal rounding,
    required Decimal netAmount,
  }) = _BillTotalsPreview;
}
