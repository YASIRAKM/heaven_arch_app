import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_return_line.dart';

part 'material_return_line_model.freezed.dart';
part 'material_return_line_model.g.dart';

/// `MaterialReturnLineDto` on the wire.
@freezed
abstract class MaterialReturnLineModel with _$MaterialReturnLineModel {
  const factory MaterialReturnLineModel({
    required String itemName,
    @DecimalConverter() required Decimal quantity,
    required String unit,
    @DecimalConverter() required Decimal rate,
    @DecimalConverter() required Decimal amount,
  }) = _MaterialReturnLineModel;

  const MaterialReturnLineModel._();

  factory MaterialReturnLineModel.fromJson(Map<String, dynamic> json) =>
      _$MaterialReturnLineModelFromJson(json);

  MaterialReturnLine toEntity() => MaterialReturnLine(
    itemName: itemName,
    quantity: quantity,
    unit: unit,
    rate: rate,
    amount: amount,
  );
}
