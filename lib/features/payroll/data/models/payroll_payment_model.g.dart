// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payroll_payment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PayrollPaymentModel _$PayrollPaymentModelFromJson(
  Map<String, dynamic> json,
) => _PayrollPaymentModel(
  id: json['id'] as String,
  payrollRunId: json['payrollRunId'] as String,
  employeeId: json['employeeId'] as String,
  employeeName: json['employeeName'] as String,
  wageType: json['wageType'] as String,
  dailyRate: const DecimalConverter().fromJson(json['dailyRate'] as Object),
  hourlyOtRate: const DecimalConverter().fromJson(
    json['hourlyOtRate'] as Object,
  ),
  shiftOtRate: const DecimalConverter().fromJson(json['shiftOtRate'] as Object),
  payableUnits: const DecimalConverter().fromJson(
    json['payableUnits'] as Object,
  ),
  regularPay: const DecimalConverter().fromJson(json['regularPay'] as Object),
  overtimeHours: const DecimalConverter().fromJson(
    json['overtimeHours'] as Object,
  ),
  overtimeShifts: const DecimalConverter().fromJson(
    json['overtimeShifts'] as Object,
  ),
  otPay: const DecimalConverter().fromJson(json['otPay'] as Object),
  grossPay: const DecimalConverter().fromJson(json['grossPay'] as Object),
  advances: const DecimalConverter().fromJson(json['advances'] as Object),
  deductions: const DecimalConverter().fromJson(json['deductions'] as Object),
  netPay: const DecimalConverter().fromJson(json['netPay'] as Object),
  attendanceIds: (json['attendanceIds'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  allocations: (json['allocations'] as List<dynamic>)
      .map((e) => LaborAllocationModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  status: json['status'] as String,
  payee: json['payee'] as String?,
  calculationNotes: json['calculationNotes'] as String?,
  paidDate: const NullableDateOnlyConverter().fromJson(
    json['paidDate'] as String?,
  ),
  paidAtUtc: const NullableUtcDateTimeConverter().fromJson(
    json['paidAtUtc'] as String?,
  ),
  paymentMode: json['paymentMode'] as String?,
  cashAccountId: json['cashAccountId'] as String?,
  paymentReference: json['paymentReference'] as String?,
  cancelledAtUtc: const NullableUtcDateTimeConverter().fromJson(
    json['cancelledAtUtc'] as String?,
  ),
  cancelReason: json['cancelReason'] as String?,
);

Map<String, dynamic> _$PayrollPaymentModelToJson(
  _PayrollPaymentModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'payrollRunId': instance.payrollRunId,
  'employeeId': instance.employeeId,
  'employeeName': instance.employeeName,
  'wageType': instance.wageType,
  'dailyRate': const DecimalConverter().toJson(instance.dailyRate),
  'hourlyOtRate': const DecimalConverter().toJson(instance.hourlyOtRate),
  'shiftOtRate': const DecimalConverter().toJson(instance.shiftOtRate),
  'payableUnits': const DecimalConverter().toJson(instance.payableUnits),
  'regularPay': const DecimalConverter().toJson(instance.regularPay),
  'overtimeHours': const DecimalConverter().toJson(instance.overtimeHours),
  'overtimeShifts': const DecimalConverter().toJson(instance.overtimeShifts),
  'otPay': const DecimalConverter().toJson(instance.otPay),
  'grossPay': const DecimalConverter().toJson(instance.grossPay),
  'advances': const DecimalConverter().toJson(instance.advances),
  'deductions': const DecimalConverter().toJson(instance.deductions),
  'netPay': const DecimalConverter().toJson(instance.netPay),
  'attendanceIds': instance.attendanceIds,
  'allocations': instance.allocations.map((e) => e.toJson()).toList(),
  'status': instance.status,
  'payee': instance.payee,
  'calculationNotes': instance.calculationNotes,
  'paidDate': const NullableDateOnlyConverter().toJson(instance.paidDate),
  'paidAtUtc': const NullableUtcDateTimeConverter().toJson(instance.paidAtUtc),
  'paymentMode': instance.paymentMode,
  'cashAccountId': instance.cashAccountId,
  'paymentReference': instance.paymentReference,
  'cancelledAtUtc': const NullableUtcDateTimeConverter().toJson(
    instance.cancelledAtUtc,
  ),
  'cancelReason': instance.cancelReason,
};
