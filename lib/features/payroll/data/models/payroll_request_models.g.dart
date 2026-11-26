// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payroll_request_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GeneratePayrollRequestModel _$GeneratePayrollRequestModelFromJson(
  Map<String, dynamic> json,
) => _GeneratePayrollRequestModel(
  weekStart: const DateOnlyConverter().fromJson(json['weekStart'] as String),
  employeeIds: (json['employeeIds'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$GeneratePayrollRequestModelToJson(
  _GeneratePayrollRequestModel instance,
) => <String, dynamic>{
  'weekStart': const DateOnlyConverter().toJson(instance.weekStart),
  'employeeIds': instance.employeeIds,
  'notes': instance.notes,
};

_MarkPaidRequestModel _$MarkPaidRequestModelFromJson(
  Map<String, dynamic> json,
) => _MarkPaidRequestModel(
  mode: json['mode'] as String,
  paidDate: const NullableDateOnlyConverter().fromJson(
    json['paidDate'] as String?,
  ),
  cashAccountId: json['cashAccountId'] as String?,
  paymentReference: json['paymentReference'] as String?,
);

Map<String, dynamic> _$MarkPaidRequestModelToJson(
  _MarkPaidRequestModel instance,
) => <String, dynamic>{
  'mode': instance.mode,
  'paidDate': const NullableDateOnlyConverter().toJson(instance.paidDate),
  'cashAccountId': instance.cashAccountId,
  'paymentReference': instance.paymentReference,
};

_CancelPaymentRequestModel _$CancelPaymentRequestModelFromJson(
  Map<String, dynamic> json,
) => _CancelPaymentRequestModel(reason: json['reason'] as String);

Map<String, dynamic> _$CancelPaymentRequestModelToJson(
  _CancelPaymentRequestModel instance,
) => <String, dynamic>{'reason': instance.reason};

_PayrollDeductionRequestModel _$PayrollDeductionRequestModelFromJson(
  Map<String, dynamic> json,
) => _PayrollDeductionRequestModel(
  employeeId: json['employeeId'] as String,
  deductionDate: const DateOnlyConverter().fromJson(
    json['deductionDate'] as String,
  ),
  amount: const DecimalConverter().fromJson(json['amount'] as Object),
  reason: json['reason'] as String,
  isApproved: json['isApproved'] as bool,
);

Map<String, dynamic> _$PayrollDeductionRequestModelToJson(
  _PayrollDeductionRequestModel instance,
) => <String, dynamic>{
  'employeeId': instance.employeeId,
  'deductionDate': const DateOnlyConverter().toJson(instance.deductionDate),
  'amount': const DecimalConverter().toJson(instance.amount),
  'reason': instance.reason,
  'isApproved': instance.isApproved,
};
