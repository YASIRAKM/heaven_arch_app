// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quotation_phase_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuotationPhaseRequestModel _$QuotationPhaseRequestModelFromJson(
  Map<String, dynamic> json,
) => _QuotationPhaseRequestModel(
  name: json['name'] as String,
  kind: const QuotationPhaseKindConverter().fromJson(json['kind']),
  sortOrder: (json['sortOrder'] as num).toInt(),
  lines: (json['lines'] as List<dynamic>)
      .map((e) => QuotationLineRequestModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$QuotationPhaseRequestModelToJson(
  _QuotationPhaseRequestModel instance,
) => <String, dynamic>{
  'name': instance.name,
  'kind': const QuotationPhaseKindConverter().toJson(instance.kind),
  'sortOrder': instance.sortOrder,
  'lines': instance.lines.map((e) => e.toJson()).toList(),
};
