import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/materials/domain/entities/bill_line_input.dart';

part 'material_bill_line_request_model.freezed.dart';
part 'material_bill_line_request_model.g.dart';

/// `MaterialBillLineRequest`. [sortOrder] follows the list order, from 1.
@freezed
abstract class MaterialBillLineRequestModel
    with _$MaterialBillLineRequestModel {
  const factory MaterialBillLineRequestModel({
    required String itemName,
    @DecimalConverter() required Decimal quantity,
    required String unit,
    @DecimalConverter() required Decimal rate,
    required bool isReturn,
    required int sortOrder,
  }) = _MaterialBillLineRequestModel;

  factory MaterialBillLineRequestModel.fromInput(
    BillLineInput input, {
    required int sortOrder,
  }) => MaterialBillLineRequestModel(
    itemName: input.itemName.trim(),
    quantity: input.quantity,
    unit: input.unit.trim(),
    rate: input.rate,
    isReturn: input.isReturn,
    sortOrder: sortOrder,
  );

  factory MaterialBillLineRequestModel.fromJson(Map<String, dynamic> json) =>
      _$MaterialBillLineRequestModelFromJson(json);
}
