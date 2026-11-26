// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'capture_draft_line_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CaptureDraftLineModel _$CaptureDraftLineModelFromJson(
  Map<String, dynamic> json,
) => _CaptureDraftLineModel(
  itemName: json['itemName'] as String,
  quantity: const DecimalConverter().fromJson(json['quantity'] as Object),
  unit: json['unit'] as String,
  rate: const DecimalConverter().fromJson(json['rate'] as Object),
  isReturn: json['isReturn'] as bool,
);

Map<String, dynamic> _$CaptureDraftLineModelToJson(
  _CaptureDraftLineModel instance,
) => <String, dynamic>{
  'itemName': instance.itemName,
  'quantity': const DecimalConverter().toJson(instance.quantity),
  'unit': instance.unit,
  'rate': const DecimalConverter().toJson(instance.rate),
  'isReturn': instance.isReturn,
};
