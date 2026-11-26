// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'material_return_line_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MaterialReturnLineModel _$MaterialReturnLineModelFromJson(
  Map<String, dynamic> json,
) => _MaterialReturnLineModel(
  itemName: json['itemName'] as String,
  quantity: const DecimalConverter().fromJson(json['quantity'] as Object),
  unit: json['unit'] as String,
  rate: const DecimalConverter().fromJson(json['rate'] as Object),
  amount: const DecimalConverter().fromJson(json['amount'] as Object),
);

Map<String, dynamic> _$MaterialReturnLineModelToJson(
  _MaterialReturnLineModel instance,
) => <String, dynamic>{
  'itemName': instance.itemName,
  'quantity': const DecimalConverter().toJson(instance.quantity),
  'unit': instance.unit,
  'rate': const DecimalConverter().toJson(instance.rate),
  'amount': const DecimalConverter().toJson(instance.amount),
};
