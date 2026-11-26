// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'material_bill_line_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MaterialBillLineModel _$MaterialBillLineModelFromJson(
  Map<String, dynamic> json,
) => _MaterialBillLineModel(
  id: json['id'] as String,
  itemName: json['itemName'] as String,
  quantity: const DecimalConverter().fromJson(json['quantity'] as Object),
  unit: json['unit'] as String,
  rate: const DecimalConverter().fromJson(json['rate'] as Object),
  amount: const DecimalConverter().fromJson(json['amount'] as Object),
  isReturn: json['isReturn'] as bool,
  sortOrder: (json['sortOrder'] as num).toInt(),
);

Map<String, dynamic> _$MaterialBillLineModelToJson(
  _MaterialBillLineModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'itemName': instance.itemName,
  'quantity': const DecimalConverter().toJson(instance.quantity),
  'unit': instance.unit,
  'rate': const DecimalConverter().toJson(instance.rate),
  'amount': const DecimalConverter().toJson(instance.amount),
  'isReturn': instance.isReturn,
  'sortOrder': instance.sortOrder,
};
