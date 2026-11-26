import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase_draft.dart';

part 'quotation_template.freezed.dart';

/// An editable starting template (API `QuotationTemplateDto`). Its phases are
/// in the request shape, so the builder can load them as a draft.
@freezed
abstract class QuotationTemplate with _$QuotationTemplate {
  const factory QuotationTemplate({
    required String id,
    required String name,
    required Decimal totalLabor,
    required Decimal totalMaterialsAndDesign,
    required Decimal designFees,
    required Decimal grandTotal,
    required List<QuotationPhaseDraft> phases,
  }) = _QuotationTemplate;
}
