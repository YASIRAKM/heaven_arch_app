// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'material_bill_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MaterialBillModel _$MaterialBillModelFromJson(
  Map<String, dynamic> json,
) => _MaterialBillModel(
  id: json['id'] as String,
  projectId: json['projectId'] as String?,
  projectName: json['projectName'] as String?,
  vendorId: json['vendorId'] as String,
  vendorName: json['vendorName'] as String,
  billNumber: json['billNumber'] as String,
  billDate: const DateOnlyConverter().fromJson(json['billDate'] as String),
  category: json['category'] as String?,
  siteReference: json['siteReference'] as String?,
  captureMode: json['captureMode'] as String,
  status: json['status'] as String,
  grossAmount: const DecimalConverter().fromJson(json['grossAmount'] as Object),
  freight: const DecimalConverter().fromJson(json['freight'] as Object),
  loading: const DecimalConverter().fromJson(json['loading'] as Object),
  otherCharges: const DecimalConverter().fromJson(
    json['otherCharges'] as Object,
  ),
  returnTotal: const DecimalConverter().fromJson(json['returnTotal'] as Object),
  otherAdjustment: const DecimalConverter().fromJson(
    json['otherAdjustment'] as Object,
  ),
  rounding: const DecimalConverter().fromJson(json['rounding'] as Object),
  netAmount: const DecimalConverter().fromJson(json['netAmount'] as Object),
  postedReturnTotal: const DecimalConverter().fromJson(
    json['postedReturnTotal'] as Object,
  ),
  netAfterReturns: const DecimalConverter().fromJson(
    json['netAfterReturns'] as Object,
  ),
  notes: json['notes'] as String?,
  sourceCaptureId: json['sourceCaptureId'] as String?,
  reviewedAtUtc: const NullableUtcDateTimeConverter().fromJson(
    json['reviewedAtUtc'] as String?,
  ),
  postedAtUtc: const NullableUtcDateTimeConverter().fromJson(
    json['postedAtUtc'] as String?,
  ),
  voidedAtUtc: const NullableUtcDateTimeConverter().fromJson(
    json['voidedAtUtc'] as String?,
  ),
  voidReason: json['voidReason'] as String?,
  lines: (json['lines'] as List<dynamic>)
      .map((e) => MaterialBillLineModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  returns: (json['returns'] as List<dynamic>)
      .map((e) => MaterialReturnModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  attachments: (json['attachments'] as List<dynamic>)
      .map((e) => FileAttachmentModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  createdAtUtc: const UtcDateTimeConverter().fromJson(
    json['createdAtUtc'] as String,
  ),
  updatedAtUtc: const UtcDateTimeConverter().fromJson(
    json['updatedAtUtc'] as String,
  ),
);

Map<String, dynamic> _$MaterialBillModelToJson(
  _MaterialBillModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'projectId': instance.projectId,
  'projectName': instance.projectName,
  'vendorId': instance.vendorId,
  'vendorName': instance.vendorName,
  'billNumber': instance.billNumber,
  'billDate': const DateOnlyConverter().toJson(instance.billDate),
  'category': instance.category,
  'siteReference': instance.siteReference,
  'captureMode': instance.captureMode,
  'status': instance.status,
  'grossAmount': const DecimalConverter().toJson(instance.grossAmount),
  'freight': const DecimalConverter().toJson(instance.freight),
  'loading': const DecimalConverter().toJson(instance.loading),
  'otherCharges': const DecimalConverter().toJson(instance.otherCharges),
  'returnTotal': const DecimalConverter().toJson(instance.returnTotal),
  'otherAdjustment': const DecimalConverter().toJson(instance.otherAdjustment),
  'rounding': const DecimalConverter().toJson(instance.rounding),
  'netAmount': const DecimalConverter().toJson(instance.netAmount),
  'postedReturnTotal': const DecimalConverter().toJson(
    instance.postedReturnTotal,
  ),
  'netAfterReturns': const DecimalConverter().toJson(instance.netAfterReturns),
  'notes': instance.notes,
  'sourceCaptureId': instance.sourceCaptureId,
  'reviewedAtUtc': const NullableUtcDateTimeConverter().toJson(
    instance.reviewedAtUtc,
  ),
  'postedAtUtc': const NullableUtcDateTimeConverter().toJson(
    instance.postedAtUtc,
  ),
  'voidedAtUtc': const NullableUtcDateTimeConverter().toJson(
    instance.voidedAtUtc,
  ),
  'voidReason': instance.voidReason,
  'lines': instance.lines.map((e) => e.toJson()).toList(),
  'returns': instance.returns.map((e) => e.toJson()).toList(),
  'attachments': instance.attachments.map((e) => e.toJson()).toList(),
  'createdAtUtc': const UtcDateTimeConverter().toJson(instance.createdAtUtc),
  'updatedAtUtc': const UtcDateTimeConverter().toJson(instance.updatedAtUtc),
};
