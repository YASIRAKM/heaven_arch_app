// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'capture_draft_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CaptureDraftModel _$CaptureDraftModelFromJson(Map<String, dynamic> json) =>
    _CaptureDraftModel(
      vendorId: json['vendorId'] as String?,
      vendorName: json['vendorName'] as String?,
      projectId: json['projectId'] as String?,
      billNumber: json['billNumber'] as String?,
      date: const NullableDateOnlyConverter().fromJson(json['date'] as String?),
      category: json['category'] as String?,
      freight: const DecimalConverter().fromJson(json['freight'] as Object),
      loading: const DecimalConverter().fromJson(json['loading'] as Object),
      otherCharges: const DecimalConverter().fromJson(
        json['otherCharges'] as Object,
      ),
      otherAdjustment: const DecimalConverter().fromJson(
        json['otherAdjustment'] as Object,
      ),
      rounding: const DecimalConverter().fromJson(json['rounding'] as Object),
      lines: (json['lines'] as List<dynamic>)
          .map((e) => CaptureDraftLineModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      expenseKind: json['expenseKind'] as String?,
      expenseName: json['expenseName'] as String?,
      amount: const NullableDecimalConverter().fromJson(json['amount']),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$CaptureDraftModelToJson(
  _CaptureDraftModel instance,
) => <String, dynamic>{
  'vendorId': instance.vendorId,
  'vendorName': instance.vendorName,
  'projectId': instance.projectId,
  'billNumber': instance.billNumber,
  'date': const NullableDateOnlyConverter().toJson(instance.date),
  'category': instance.category,
  'freight': const DecimalConverter().toJson(instance.freight),
  'loading': const DecimalConverter().toJson(instance.loading),
  'otherCharges': const DecimalConverter().toJson(instance.otherCharges),
  'otherAdjustment': const DecimalConverter().toJson(instance.otherAdjustment),
  'rounding': const DecimalConverter().toJson(instance.rounding),
  'lines': instance.lines.map((e) => e.toJson()).toList(),
  'expenseKind': instance.expenseKind,
  'expenseName': instance.expenseName,
  'amount': const NullableDecimalConverter().toJson(instance.amount),
  'notes': instance.notes,
};
