import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase_draft.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase_kind.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase_totals_preview.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_totals_preview.dart';

/// Preview port of the API's `QuotationCalculator.Calculate`
/// (`Domain/Calculations/QuotationCalculator.cs`), for live totals in the
/// builder before saving.
///
/// Line total = labour + material; phase subtotals; construction labour and
/// material; design and permission fees (whole design phase subtotals); grand
/// total = sum of phase subtotals. Every amount rounds like `Money.Round`.
/// It never throws: rejecting empty or negative input is the form's and the
/// server's job, and the saved quotation shows the server's figures.
abstract final class QuotationPreviewCalculator {
  static QuotationTotalsPreview calculate(List<QuotationPhaseDraft> phases) {
    final computed = <QuotationPhaseTotalsPreview>[];
    var constructionLabor = Decimal.zero;
    var constructionMaterial = Decimal.zero;
    var designFees = Decimal.zero;
    var designLabor = Decimal.zero;
    var grand = Decimal.zero;
    for (final phase in phases) {
      var labor = Decimal.zero;
      var material = Decimal.zero;
      for (final line in phase.lines) {
        labor += roundMoney(line.laborAmount);
        material += roundMoney(line.materialAmount);
      }
      labor = roundMoney(labor);
      material = roundMoney(material);
      final subtotal = roundMoney(labor + material);
      computed.add(
        QuotationPhaseTotalsPreview(
          laborSubtotal: labor,
          materialSubtotal: material,
          subtotal: subtotal,
        ),
      );
      switch (phase.kind) {
        case QuotationPhaseKind.construction:
          constructionLabor += labor;
          constructionMaterial += material;
        case QuotationPhaseKind.designPermission:
          designFees += subtotal;
          designLabor += labor;
        case QuotationPhaseKind.unknown:
          break;
      }
      grand += subtotal;
    }
    final laborTotal = roundMoney(constructionLabor);
    final materialTotal = roundMoney(constructionMaterial);
    final fees = roundMoney(designFees);
    return QuotationTotalsPreview(
      phases: computed,
      constructionLaborSubtotal: laborTotal,
      constructionMaterialSubtotal: materialTotal,
      designFees: fees,
      totalLabor: laborTotal + designLabor,
      totalMaterialsAndDesign: materialTotal + fees,
      grandTotal: roundMoney(grand),
    );
  }

  /// `Money.Round`: 2 places, half away from zero.
  static Decimal roundMoney(Decimal value) {
    final rounded = value.abs().round(scale: 2);
    return value < Decimal.zero ? -rounded : rounded;
  }
}
