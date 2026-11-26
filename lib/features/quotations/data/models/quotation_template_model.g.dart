// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quotation_template_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuotationTemplateModel _$QuotationTemplateModelFromJson(
  Map<String, dynamic> json,
) => _QuotationTemplateModel(
  id: json['id'] as String,
  name: json['name'] as String,
  totalLabor: const DecimalConverter().fromJson(json['totalLabor'] as Object),
  totalMaterialsAndDesign: const DecimalConverter().fromJson(
    json['totalMaterialsAndDesign'] as Object,
  ),
  designFees: const DecimalConverter().fromJson(json['designFees'] as Object),
  grandTotal: const DecimalConverter().fromJson(json['grandTotal'] as Object),
  phases: (json['phases'] as List<dynamic>)
      .map(
        (e) => QuotationPhaseRequestModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
);

Map<String, dynamic> _$QuotationTemplateModelToJson(
  _QuotationTemplateModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'totalLabor': const DecimalConverter().toJson(instance.totalLabor),
  'totalMaterialsAndDesign': const DecimalConverter().toJson(
    instance.totalMaterialsAndDesign,
  ),
  'designFees': const DecimalConverter().toJson(instance.designFees),
  'grandTotal': const DecimalConverter().toJson(instance.grandTotal),
  'phases': instance.phases.map((e) => e.toJson()).toList(),
};
