// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quotation_summary_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuotationSummaryModel _$QuotationSummaryModelFromJson(
  Map<String, dynamic> json,
) => _QuotationSummaryModel(
  id: json['id'] as String,
  quotationNumber: json['quotationNumber'] as String,
  version: (json['version'] as num).toInt(),
  kind: const QuotationKindConverter().fromJson(json['kind']),
  title: json['title'] as String,
  quotationDate: const DateOnlyConverter().fromJson(
    json['quotationDate'] as String,
  ),
  status: const QuotationStatusConverter().fromJson(json['status']),
  grandTotal: const DecimalConverter().fromJson(json['grandTotal'] as Object),
  approvedAtUtc: const NullableUtcDateTimeConverter().fromJson(
    json['approvedAtUtc'] as String?,
  ),
);

Map<String, dynamic> _$QuotationSummaryModelToJson(
  _QuotationSummaryModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'quotationNumber': instance.quotationNumber,
  'version': instance.version,
  'kind': const QuotationKindConverter().toJson(instance.kind),
  'title': instance.title,
  'quotationDate': const DateOnlyConverter().toJson(instance.quotationDate),
  'status': const QuotationStatusConverter().toJson(instance.status),
  'grandTotal': const DecimalConverter().toJson(instance.grandTotal),
  'approvedAtUtc': const NullableUtcDateTimeConverter().toJson(
    instance.approvedAtUtc,
  ),
};
