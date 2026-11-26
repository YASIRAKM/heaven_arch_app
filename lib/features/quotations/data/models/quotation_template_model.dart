import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_phase_request_model.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_template.dart';

part 'quotation_template_model.freezed.dart';
part 'quotation_template_model.g.dart';

/// Wire shape of `QuotationTemplateDto`. Its phases use the request shape.
@freezed
abstract class QuotationTemplateModel with _$QuotationTemplateModel {
  const factory QuotationTemplateModel({
    required String id,
    required String name,
    @DecimalConverter() required Decimal totalLabor,
    @DecimalConverter() required Decimal totalMaterialsAndDesign,
    @DecimalConverter() required Decimal designFees,
    @DecimalConverter() required Decimal grandTotal,
    required List<QuotationPhaseRequestModel> phases,
  }) = _QuotationTemplateModel;

  const QuotationTemplateModel._();

  factory QuotationTemplateModel.fromJson(Map<String, dynamic> json) =>
      _$QuotationTemplateModelFromJson(json);

  QuotationTemplate toEntity() => QuotationTemplate(
    id: id,
    name: name,
    totalLabor: totalLabor,
    totalMaterialsAndDesign: totalMaterialsAndDesign,
    designFees: designFees,
    grandTotal: grandTotal,
    phases: [for (final phase in phases) phase.toDraft()],
  );
}
