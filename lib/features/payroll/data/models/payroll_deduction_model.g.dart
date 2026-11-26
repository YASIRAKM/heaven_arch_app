// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payroll_deduction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PayrollDeductionModel _$PayrollDeductionModelFromJson(
  Map<String, dynamic> json,
) => _PayrollDeductionModel(
  id: json['id'] as String,
  employeeId: json['employeeId'] as String,
  employeeName: json['employeeName'] as String,
  deductionDate: const DateOnlyConverter().fromJson(
    json['deductionDate'] as String,
  ),
  amount: const DecimalConverter().fromJson(json['amount'] as Object),
  reason: json['reason'] as String,
  isApproved: json['isApproved'] as bool,
  createdAtUtc: const UtcDateTimeConverter().fromJson(
    json['createdAtUtc'] as String,
  ),
  appliedToPaymentId: json['appliedToPaymentId'] as String?,
);

Map<String, dynamic> _$PayrollDeductionModelToJson(
  _PayrollDeductionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'employeeId': instance.employeeId,
  'employeeName': instance.employeeName,
  'deductionDate': const DateOnlyConverter().toJson(instance.deductionDate),
  'amount': const DecimalConverter().toJson(instance.amount),
  'reason': instance.reason,
  'isApproved': instance.isApproved,
  'createdAtUtc': const UtcDateTimeConverter().toJson(instance.createdAtUtc),
  'appliedToPaymentId': instance.appliedToPaymentId,
};
