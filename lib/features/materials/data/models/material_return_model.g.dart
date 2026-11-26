// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'material_return_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MaterialReturnModel _$MaterialReturnModelFromJson(
  Map<String, dynamic> json,
) => _MaterialReturnModel(
  id: json['id'] as String,
  returnDate: const DateOnlyConverter().fromJson(json['returnDate'] as String),
  amount: const DecimalConverter().fromJson(json['amount'] as Object),
  reason: json['reason'] as String?,
  lines: (json['lines'] as List<dynamic>)
      .map((e) => MaterialReturnLineModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  createdAtUtc: const UtcDateTimeConverter().fromJson(
    json['createdAtUtc'] as String,
  ),
);

Map<String, dynamic> _$MaterialReturnModelToJson(
  _MaterialReturnModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'returnDate': const DateOnlyConverter().toJson(instance.returnDate),
  'amount': const DecimalConverter().toJson(instance.amount),
  'reason': instance.reason,
  'lines': instance.lines.map((e) => e.toJson()).toList(),
  'createdAtUtc': const UtcDateTimeConverter().toJson(instance.createdAtUtc),
};
