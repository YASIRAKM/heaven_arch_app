// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quotation_line_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuotationLineModel _$QuotationLineModelFromJson(Map<String, dynamic> json) =>
    _QuotationLineModel(
      id: json['id'] as String,
      itemNo: json['itemNo'] as String,
      description: json['description'] as String,
      laborAmount: const DecimalConverter().fromJson(
        json['laborAmount'] as Object,
      ),
      materialAmount: const DecimalConverter().fromJson(
        json['materialAmount'] as Object,
      ),
      lineTotal: const DecimalConverter().fromJson(json['lineTotal'] as Object),
      sortOrder: (json['sortOrder'] as num).toInt(),
    );

Map<String, dynamic> _$QuotationLineModelToJson(
  _QuotationLineModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'itemNo': instance.itemNo,
  'description': instance.description,
  'laborAmount': const DecimalConverter().toJson(instance.laborAmount),
  'materialAmount': const DecimalConverter().toJson(instance.materialAmount),
  'lineTotal': const DecimalConverter().toJson(instance.lineTotal),
  'sortOrder': instance.sortOrder,
};
