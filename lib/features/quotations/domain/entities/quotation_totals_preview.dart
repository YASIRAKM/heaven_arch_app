import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase_totals_preview.dart';

part 'quotation_totals_preview.freezed.dart';

/// Live totals of a draft while it is being built, in the same buckets as the
/// server's `QuotationTotals`. A preview only: a saved quotation's totals come
/// from the server.
@freezed
abstract class QuotationTotalsPreview with _$QuotationTotalsPreview {
  const factory QuotationTotalsPreview({
    required List<QuotationPhaseTotalsPreview> phases,
    required Decimal constructionLaborSubtotal,
    required Decimal constructionMaterialSubtotal,
    required Decimal designFees,
    required Decimal totalLabor,
    required Decimal totalMaterialsAndDesign,
    required Decimal grandTotal,
  }) = _QuotationTotalsPreview;
}
