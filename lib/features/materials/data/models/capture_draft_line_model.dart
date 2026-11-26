import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_draft_line.dart';

part 'capture_draft_line_model.freezed.dart';
part 'capture_draft_line_model.g.dart';

/// `CaptureDraftLine` on the wire, read and sent.
@freezed
abstract class CaptureDraftLineModel with _$CaptureDraftLineModel {
  const factory CaptureDraftLineModel({
    required String itemName,
    @DecimalConverter() required Decimal quantity,
    required String unit,
    @DecimalConverter() required Decimal rate,
    required bool isReturn,
  }) = _CaptureDraftLineModel;

  const CaptureDraftLineModel._();

  factory CaptureDraftLineModel.fromJson(Map<String, dynamic> json) =>
      _$CaptureDraftLineModelFromJson(json);

  factory CaptureDraftLineModel.fromEntity(CaptureDraftLine line) =>
      CaptureDraftLineModel(
        itemName: line.itemName,
        quantity: line.quantity,
        unit: line.unit,
        rate: line.rate,
        isReturn: line.isReturn,
      );

  CaptureDraftLine toEntity() => CaptureDraftLine(
    itemName: itemName,
    quantity: quantity,
    unit: unit,
    rate: rate,
    isReturn: isReturn,
  );
}
