import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/features/materials/domain/calculations/bill_totals_preview.dart';
import 'package:heavens_architecture/features/materials/domain/entities/bill_line_input.dart';
import 'package:heavens_architecture/features/materials/domain/entities/return_line_input.dart';

/// Port of `Domain/Calculations/MaterialBillCalculator.cs` for the live
/// preview in the bill editor only. The server recalculates on save, and
/// posting requires the confirmed total to match the server's net.
///
/// line amount = round(quantity × rate)
/// gross = Σ non-return lines, returns = Σ return lines
/// net = round(gross + freight + loading + otherCharges − returns
///             + otherAdjustment + rounding)
/// Rounding is `Money.Round`: 2 places, half away from zero.
abstract final class MaterialBillCalculator {
  /// `MaterialBillCalculator.CommonUnits`.
  static const commonUnits = [
    'KG',
    'NOS',
    'LTR',
    'ROL',
    'MTR',
    'GRM',
    'Pieces',
    'BAG',
    'SQFT',
    'CFT',
    'TON',
  ];

  /// `Money.Round`.
  static Decimal roundMoney(Decimal value) => value.round(scale: 2);

  static Decimal lineAmount(Decimal quantity, Decimal rate) =>
      roundMoney(quantity * rate);

  /// Amount of a return, as `MaterialBillService.AddReturnAsync` computes it:
  /// `Money.Round(Σ LineAmount(quantity, rate))`. The server refuses it
  /// unless it is above zero and at most the bill's net after returns.
  static Decimal returnAmount(List<ReturnLineInput> lines) {
    var total = Decimal.zero;
    for (final line in lines) {
      total += lineAmount(line.quantity, line.rate);
    }
    return roundMoney(total);
  }

  static BillTotalsPreview preview({
    required List<BillLineInput> lines,
    required Decimal freight,
    required Decimal loading,
    required Decimal otherCharges,
    required Decimal otherAdjustment,
    required Decimal rounding,
  }) {
    final amounts = [for (final l in lines) lineAmount(l.quantity, l.rate)];
    var gross = Decimal.zero;
    var returns = Decimal.zero;
    for (final (index, line) in lines.indexed) {
      if (line.isReturn) {
        returns += amounts[index];
      } else {
        gross += amounts[index];
      }
    }
    gross = roundMoney(gross);
    returns = roundMoney(returns);
    final net = roundMoney(
      gross +
          freight +
          loading +
          otherCharges -
          returns +
          otherAdjustment +
          rounding,
    );
    return BillTotalsPreview(
      lineAmounts: amounts,
      grossAmount: gross,
      returnTotal: returns,
      freight: roundMoney(freight),
      loading: roundMoney(loading),
      otherCharges: roundMoney(otherCharges),
      otherAdjustment: roundMoney(otherAdjustment),
      rounding: roundMoney(rounding),
      netAmount: net,
    );
  }
}
