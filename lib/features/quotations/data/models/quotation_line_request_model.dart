import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_line_draft.dart';

part 'quotation_line_request_model.freezed.dart';
part 'quotation_line_request_model.g.dart';

/// Wire shape of `QuotationLineRequest`, also used by template phases.
@freezed
abstract class QuotationLineRequestModel with _$QuotationLineRequestModel {
  const factory QuotationLineRequestModel({
    required String itemNo,
    required String description,
    @DecimalConverter() required Decimal laborAmount,
    @DecimalConverter() required Decimal materialAmount,
    required int sortOrder,
  }) = _QuotationLineRequestModel;

  const QuotationLineRequestModel._();

  factory QuotationLineRequestModel.fromJson(Map<String, dynamic> json) =>
      _$QuotationLineRequestModelFromJson(json);

  factory QuotationLineRequestModel.fromDraft(QuotationLineDraft draft) =>
      QuotationLineRequestModel(
        itemNo: draft.itemNo,
        description: draft.description,
        laborAmount: draft.laborAmount,
        materialAmount: draft.materialAmount,
        sortOrder: draft.sortOrder,
      );

  QuotationLineDraft toDraft() => QuotationLineDraft(
    itemNo: itemNo,
    description: description,
    laborAmount: laborAmount,
    materialAmount: materialAmount,
    sortOrder: sortOrder,
  );
}
