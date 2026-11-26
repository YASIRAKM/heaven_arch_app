// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quotation_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuotationRequestModel _$QuotationRequestModelFromJson(
  Map<String, dynamic> json,
) => _QuotationRequestModel(
  kind: const QuotationKindConverter().fromJson(json['kind']),
  title: json['title'] as String,
  quotationDate: const DateOnlyConverter().fromJson(
    json['quotationDate'] as String,
  ),
  validUntil: const NullableDateOnlyConverter().fromJson(
    json['validUntil'] as String?,
  ),
  notes: json['notes'] as String?,
  phases: (json['phases'] as List<dynamic>?)
      ?.map(
        (e) => QuotationPhaseRequestModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  useDefaultTemplate: json['useDefaultTemplate'] as bool,
);

Map<String, dynamic> _$QuotationRequestModelToJson(
  _QuotationRequestModel instance,
) => <String, dynamic>{
  'kind': const QuotationKindConverter().toJson(instance.kind),
  'title': instance.title,
  'quotationDate': const DateOnlyConverter().toJson(instance.quotationDate),
  'validUntil': const NullableDateOnlyConverter().toJson(instance.validUntil),
  'notes': instance.notes,
  'phases': instance.phases?.map((e) => e.toJson()).toList(),
  'useDefaultTemplate': instance.useDefaultTemplate,
};
