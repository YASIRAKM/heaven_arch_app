import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_line.dart';

part 'quotation_line_model.freezed.dart';
part 'quotation_line_model.g.dart';

/// Wire shape of `QuotationLineDto`.
@freezed
abstract class QuotationLineModel with _$QuotationLineModel {
  const factory QuotationLineModel({
    required String id,
    required String itemNo,
    required String description,
    @DecimalConverter() required Decimal laborAmount,
    @DecimalConverter() required Decimal materialAmount,
    @DecimalConverter() required Decimal lineTotal,
    required int sortOrder,
  }) = _QuotationLineModel;

  const QuotationLineModel._();

  factory QuotationLineModel.fromJson(Map<String, dynamic> json) =>
      _$QuotationLineModelFromJson(json);

  QuotationLine toEntity() => QuotationLine(
    id: id,
    itemNo: itemNo,
    description: description,
    laborAmount: laborAmount,
    materialAmount: materialAmount,
    lineTotal: lineTotal,
    sortOrder: sortOrder,
  );
}
