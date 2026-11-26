import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_line.dart';

part 'material_bill_line_model.freezed.dart';
part 'material_bill_line_model.g.dart';

/// `MaterialBillLineDto` on the wire.
@freezed
abstract class MaterialBillLineModel with _$MaterialBillLineModel {
  const factory MaterialBillLineModel({
    required String id,
    required String itemName,
    @DecimalConverter() required Decimal quantity,
    required String unit,
    @DecimalConverter() required Decimal rate,
    @DecimalConverter() required Decimal amount,
    required bool isReturn,
    required int sortOrder,
  }) = _MaterialBillLineModel;

  const MaterialBillLineModel._();

  factory MaterialBillLineModel.fromJson(Map<String, dynamic> json) =>
      _$MaterialBillLineModelFromJson(json);

  MaterialBillLine toEntity() => MaterialBillLine(
    id: id,
    itemName: itemName,
    quantity: quantity,
    unit: unit,
    rate: rate,
    amount: amount,
    isReturn: isReturn,
    sortOrder: sortOrder,
  );
}
