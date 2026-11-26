import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_return_input.dart';

part 'material_return_request_model.freezed.dart';
part 'material_return_request_model.g.dart';

/// `MaterialReturnLineRequest`.
@freezed
abstract class MaterialReturnLineRequestModel
    with _$MaterialReturnLineRequestModel {
  const factory MaterialReturnLineRequestModel({
    required String itemName,
    @DecimalConverter() required Decimal quantity,
    required String unit,
    @DecimalConverter() required Decimal rate,
  }) = _MaterialReturnLineRequestModel;

  factory MaterialReturnLineRequestModel.fromJson(Map<String, dynamic> json) =>
      _$MaterialReturnLineRequestModelFromJson(json);
}

/// `MaterialReturnRequest` body for `POST /material-bills/{id}/returns`.
@freezed
abstract class MaterialReturnRequestModel with _$MaterialReturnRequestModel {
  const factory MaterialReturnRequestModel({
    @DateOnlyConverter() required DateTime returnDate,
    required String? reason,
    required List<MaterialReturnLineRequestModel> lines,
  }) = _MaterialReturnRequestModel;

  factory MaterialReturnRequestModel.fromInput(MaterialReturnInput input) {
    final reason = input.reason?.trim();
    return MaterialReturnRequestModel(
      returnDate: input.returnDate,
      reason: reason == null || reason.isEmpty ? null : reason,
      lines: [
        for (final line in input.lines)
          MaterialReturnLineRequestModel(
            itemName: line.itemName.trim(),
            quantity: line.quantity,
            unit: line.unit.trim(),
            rate: line.rate,
          ),
      ],
    );
  }

  factory MaterialReturnRequestModel.fromJson(Map<String, dynamic> json) =>
      _$MaterialReturnRequestModelFromJson(json);
}
