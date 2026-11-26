// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'material_return_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MaterialReturnLineRequestModel _$MaterialReturnLineRequestModelFromJson(
  Map<String, dynamic> json,
) => _MaterialReturnLineRequestModel(
  itemName: json['itemName'] as String,
  quantity: const DecimalConverter().fromJson(json['quantity'] as Object),
  unit: json['unit'] as String,
  rate: const DecimalConverter().fromJson(json['rate'] as Object),
);

Map<String, dynamic> _$MaterialReturnLineRequestModelToJson(
  _MaterialReturnLineRequestModel instance,
) => <String, dynamic>{
  'itemName': instance.itemName,
  'quantity': const DecimalConverter().toJson(instance.quantity),
  'unit': instance.unit,
  'rate': const DecimalConverter().toJson(instance.rate),
};

_MaterialReturnRequestModel _$MaterialReturnRequestModelFromJson(
  Map<String, dynamic> json,
) => _MaterialReturnRequestModel(
  returnDate: const DateOnlyConverter().fromJson(json['returnDate'] as String),
  reason: json['reason'] as String?,
  lines: (json['lines'] as List<dynamic>)
      .map(
        (e) =>
            MaterialReturnLineRequestModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
);

Map<String, dynamic> _$MaterialReturnRequestModelToJson(
  _MaterialReturnRequestModel instance,
) => <String, dynamic>{
  'returnDate': const DateOnlyConverter().toJson(instance.returnDate),
  'reason': instance.reason,
  'lines': instance.lines.map((e) => e.toJson()).toList(),
};
