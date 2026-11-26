// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quotation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuotationModel _$QuotationModelFromJson(
  Map<String, dynamic> json,
) => _QuotationModel(
  id: json['id'] as String,
  projectId: json['projectId'] as String,
  projectName: json['projectName'] as String,
  quotationNumber: json['quotationNumber'] as String,
  version: (json['version'] as num).toInt(),
  rootQuotationId: json['rootQuotationId'] as String,
  previousVersionId: json['previousVersionId'] as String?,
  kind: const QuotationKindConverter().fromJson(json['kind']),
  title: json['title'] as String,
  quotationDate: const DateOnlyConverter().fromJson(
    json['quotationDate'] as String,
  ),
  validUntil: const NullableDateOnlyConverter().fromJson(
    json['validUntil'] as String?,
  ),
  status: const QuotationStatusConverter().fromJson(json['status']),
  constructionLaborSubtotal: const DecimalConverter().fromJson(
    json['constructionLaborSubtotal'] as Object,
  ),
  constructionMaterialSubtotal: const DecimalConverter().fromJson(
    json['constructionMaterialSubtotal'] as Object,
  ),
  designFees: const DecimalConverter().fromJson(json['designFees'] as Object),
  totalLabor: const DecimalConverter().fromJson(json['totalLabor'] as Object),
  totalMaterialsAndDesign: const DecimalConverter().fromJson(
    json['totalMaterialsAndDesign'] as Object,
  ),
  grandTotal: const DecimalConverter().fromJson(json['grandTotal'] as Object),
  notes: json['notes'] as String?,
  submittedAtUtc: const NullableUtcDateTimeConverter().fromJson(
    json['submittedAtUtc'] as String?,
  ),
  approvedByUserId: json['approvedByUserId'] as String?,
  approvedAtUtc: const NullableUtcDateTimeConverter().fromJson(
    json['approvedAtUtc'] as String?,
  ),
  rejectedAtUtc: const NullableUtcDateTimeConverter().fromJson(
    json['rejectedAtUtc'] as String?,
  ),
  rejectReason: json['rejectReason'] as String?,
  phases: (json['phases'] as List<dynamic>)
      .map((e) => QuotationPhaseModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  createdAtUtc: const UtcDateTimeConverter().fromJson(
    json['createdAtUtc'] as String,
  ),
  updatedAtUtc: const UtcDateTimeConverter().fromJson(
    json['updatedAtUtc'] as String,
  ),
);

Map<String, dynamic> _$QuotationModelToJson(
  _QuotationModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'projectId': instance.projectId,
  'projectName': instance.projectName,
  'quotationNumber': instance.quotationNumber,
  'version': instance.version,
  'rootQuotationId': instance.rootQuotationId,
  'previousVersionId': instance.previousVersionId,
  'kind': const QuotationKindConverter().toJson(instance.kind),
  'title': instance.title,
  'quotationDate': const DateOnlyConverter().toJson(instance.quotationDate),
  'validUntil': const NullableDateOnlyConverter().toJson(instance.validUntil),
  'status': const QuotationStatusConverter().toJson(instance.status),
  'constructionLaborSubtotal': const DecimalConverter().toJson(
    instance.constructionLaborSubtotal,
  ),
  'constructionMaterialSubtotal': const DecimalConverter().toJson(
    instance.constructionMaterialSubtotal,
  ),
  'designFees': const DecimalConverter().toJson(instance.designFees),
  'totalLabor': const DecimalConverter().toJson(instance.totalLabor),
  'totalMaterialsAndDesign': const DecimalConverter().toJson(
    instance.totalMaterialsAndDesign,
  ),
  'grandTotal': const DecimalConverter().toJson(instance.grandTotal),
  'notes': instance.notes,
  'submittedAtUtc': const NullableUtcDateTimeConverter().toJson(
    instance.submittedAtUtc,
  ),
  'approvedByUserId': instance.approvedByUserId,
  'approvedAtUtc': const NullableUtcDateTimeConverter().toJson(
    instance.approvedAtUtc,
  ),
  'rejectedAtUtc': const NullableUtcDateTimeConverter().toJson(
    instance.rejectedAtUtc,
  ),
  'rejectReason': instance.rejectReason,
  'phases': instance.phases.map((e) => e.toJson()).toList(),
  'createdAtUtc': const UtcDateTimeConverter().toJson(instance.createdAtUtc),
  'updatedAtUtc': const UtcDateTimeConverter().toJson(instance.updatedAtUtc),
};
