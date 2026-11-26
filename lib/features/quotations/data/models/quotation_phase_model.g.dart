// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quotation_phase_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuotationPhaseModel _$QuotationPhaseModelFromJson(Map<String, dynamic> json) =>
    _QuotationPhaseModel(
      id: json['id'] as String,
      name: json['name'] as String,
      kind: const QuotationPhaseKindConverter().fromJson(json['kind']),
      sortOrder: (json['sortOrder'] as num).toInt(),
      laborSubtotal: const DecimalConverter().fromJson(
        json['laborSubtotal'] as Object,
      ),
      materialSubtotal: const DecimalConverter().fromJson(
        json['materialSubtotal'] as Object,
      ),
      subtotal: const DecimalConverter().fromJson(json['subtotal'] as Object),
      lines: (json['lines'] as List<dynamic>)
          .map((e) => QuotationLineModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$QuotationPhaseModelToJson(
  _QuotationPhaseModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'kind': const QuotationPhaseKindConverter().toJson(instance.kind),
  'sortOrder': instance.sortOrder,
  'laborSubtotal': const DecimalConverter().toJson(instance.laborSubtotal),
  'materialSubtotal': const DecimalConverter().toJson(
    instance.materialSubtotal,
  ),
  'subtotal': const DecimalConverter().toJson(instance.subtotal),
  'lines': instance.lines.map((e) => e.toJson()).toList(),
};
