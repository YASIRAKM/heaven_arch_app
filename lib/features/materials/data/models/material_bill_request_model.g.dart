// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'material_bill_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MaterialBillRequestModel _$MaterialBillRequestModelFromJson(
  Map<String, dynamic> json,
) => _MaterialBillRequestModel(
  projectId: json['projectId'] as String?,
  vendorId: json['vendorId'] as String,
  billNumber: json['billNumber'] as String,
  billDate: const DateOnlyConverter().fromJson(json['billDate'] as String),
  category: json['category'] as String?,
  siteReference: json['siteReference'] as String?,
  freight: const DecimalConverter().fromJson(json['freight'] as Object),
  loading: const DecimalConverter().fromJson(json['loading'] as Object),
  otherCharges: const DecimalConverter().fromJson(
    json['otherCharges'] as Object,
  ),
  otherAdjustment: const DecimalConverter().fromJson(
    json['otherAdjustment'] as Object,
  ),
  rounding: const DecimalConverter().fromJson(json['rounding'] as Object),
  notes: json['notes'] as String?,
  lines: (json['lines'] as List<dynamic>)
      .map(
        (e) => MaterialBillLineRequestModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
);

Map<String, dynamic> _$MaterialBillRequestModelToJson(
  _MaterialBillRequestModel instance,
) => <String, dynamic>{
  'projectId': instance.projectId,
  'vendorId': instance.vendorId,
  'billNumber': instance.billNumber,
  'billDate': const DateOnlyConverter().toJson(instance.billDate),
  'category': instance.category,
  'siteReference': instance.siteReference,
  'freight': const DecimalConverter().toJson(instance.freight),
  'loading': const DecimalConverter().toJson(instance.loading),
  'otherCharges': const DecimalConverter().toJson(instance.otherCharges),
  'otherAdjustment': const DecimalConverter().toJson(instance.otherAdjustment),
  'rounding': const DecimalConverter().toJson(instance.rounding),
  'notes': instance.notes,
  'lines': instance.lines.map((e) => e.toJson()).toList(),
};
