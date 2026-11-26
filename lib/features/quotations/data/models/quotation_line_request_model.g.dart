// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quotation_line_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuotationLineRequestModel _$QuotationLineRequestModelFromJson(
  Map<String, dynamic> json,
) => _QuotationLineRequestModel(
  itemNo: json['itemNo'] as String,
  description: json['description'] as String,
  laborAmount: const DecimalConverter().fromJson(json['laborAmount'] as Object),
  materialAmount: const DecimalConverter().fromJson(
    json['materialAmount'] as Object,
  ),
  sortOrder: (json['sortOrder'] as num).toInt(),
);

Map<String, dynamic> _$QuotationLineRequestModelToJson(
  _QuotationLineRequestModel instance,
) => <String, dynamic>{
  'itemNo': instance.itemNo,
  'description': instance.description,
  'laborAmount': const DecimalConverter().toJson(instance.laborAmount),
  'materialAmount': const DecimalConverter().toJson(instance.materialAmount),
  'sortOrder': instance.sortOrder,
};
