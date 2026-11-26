// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'material_bill_line_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MaterialBillLineRequestModel _$MaterialBillLineRequestModelFromJson(
  Map<String, dynamic> json,
) => _MaterialBillLineRequestModel(
  itemName: json['itemName'] as String,
  quantity: const DecimalConverter().fromJson(json['quantity'] as Object),
  unit: json['unit'] as String,
  rate: const DecimalConverter().fromJson(json['rate'] as Object),
  isReturn: json['isReturn'] as bool,
  sortOrder: (json['sortOrder'] as num).toInt(),
);

Map<String, dynamic> _$MaterialBillLineRequestModelToJson(
  _MaterialBillLineRequestModel instance,
) => <String, dynamic>{
  'itemName': instance.itemName,
  'quantity': const DecimalConverter().toJson(instance.quantity),
  'unit': instance.unit,
  'rate': const DecimalConverter().toJson(instance.rate),
  'isReturn': instance.isReturn,
  'sortOrder': instance.sortOrder,
};
