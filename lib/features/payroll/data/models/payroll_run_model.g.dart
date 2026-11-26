// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payroll_run_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PayrollRunModel _$PayrollRunModelFromJson(
  Map<String, dynamic> json,
) => _PayrollRunModel(
  id: json['id'] as String,
  weekStart: const DateOnlyConverter().fromJson(json['weekStart'] as String),
  weekEnd: const DateOnlyConverter().fromJson(json['weekEnd'] as String),
  status: json['status'] as String,
  totalRegularPay: const DecimalConverter().fromJson(
    json['totalRegularPay'] as Object,
  ),
  totalOtPay: const DecimalConverter().fromJson(json['totalOtPay'] as Object),
  totalAdvances: const DecimalConverter().fromJson(
    json['totalAdvances'] as Object,
  ),
  totalDeductions: const DecimalConverter().fromJson(
    json['totalDeductions'] as Object,
  ),
  totalNetPay: const DecimalConverter().fromJson(json['totalNetPay'] as Object),
  paymentCount: (json['paymentCount'] as num).toInt(),
  paidCount: (json['paidCount'] as num).toInt(),
  generatedAtUtc: const UtcDateTimeConverter().fromJson(
    json['generatedAtUtc'] as String,
  ),
  approvedByUserId: json['approvedByUserId'] as String?,
  approvedAtUtc: const NullableUtcDateTimeConverter().fromJson(
    json['approvedAtUtc'] as String?,
  ),
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$PayrollRunModelToJson(
  _PayrollRunModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'weekStart': const DateOnlyConverter().toJson(instance.weekStart),
  'weekEnd': const DateOnlyConverter().toJson(instance.weekEnd),
  'status': instance.status,
  'totalRegularPay': const DecimalConverter().toJson(instance.totalRegularPay),
  'totalOtPay': const DecimalConverter().toJson(instance.totalOtPay),
  'totalAdvances': const DecimalConverter().toJson(instance.totalAdvances),
  'totalDeductions': const DecimalConverter().toJson(instance.totalDeductions),
  'totalNetPay': const DecimalConverter().toJson(instance.totalNetPay),
  'paymentCount': instance.paymentCount,
  'paidCount': instance.paidCount,
  'generatedAtUtc': const UtcDateTimeConverter().toJson(
    instance.generatedAtUtc,
  ),
  'approvedByUserId': instance.approvedByUserId,
  'approvedAtUtc': const NullableUtcDateTimeConverter().toJson(
    instance.approvedAtUtc,
  ),
  'notes': instance.notes,
};
