// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payroll_report_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PayrollReportModel _$PayrollReportModelFromJson(Map<String, dynamic> json) =>
    _PayrollReportModel(
      meta: ReportMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
      rows: (json['rows'] as List<dynamic>)
          .map((e) => PayrollReportRowModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalRegular: const DecimalConverter().fromJson(
        json['totalRegular'] as Object,
      ),
      totalOt: const DecimalConverter().fromJson(json['totalOt'] as Object),
      totalAdvances: const DecimalConverter().fromJson(
        json['totalAdvances'] as Object,
      ),
      totalDeductions: const DecimalConverter().fromJson(
        json['totalDeductions'] as Object,
      ),
      totalNet: const DecimalConverter().fromJson(json['totalNet'] as Object),
      totalPaid: const DecimalConverter().fromJson(json['totalPaid'] as Object),
      totalPending: const DecimalConverter().fromJson(
        json['totalPending'] as Object,
      ),
    );

Map<String, dynamic> _$PayrollReportModelToJson(
  _PayrollReportModel instance,
) => <String, dynamic>{
  'meta': instance.meta.toJson(),
  'rows': instance.rows.map((e) => e.toJson()).toList(),
  'totalRegular': const DecimalConverter().toJson(instance.totalRegular),
  'totalOt': const DecimalConverter().toJson(instance.totalOt),
  'totalAdvances': const DecimalConverter().toJson(instance.totalAdvances),
  'totalDeductions': const DecimalConverter().toJson(instance.totalDeductions),
  'totalNet': const DecimalConverter().toJson(instance.totalNet),
  'totalPaid': const DecimalConverter().toJson(instance.totalPaid),
  'totalPending': const DecimalConverter().toJson(instance.totalPending),
};

_PayrollReportRowModel _$PayrollReportRowModelFromJson(
  Map<String, dynamic> json,
) => _PayrollReportRowModel(
  employeeId: json['employeeId'] as String,
  employeeName: json['employeeName'] as String,
  weeks: (json['weeks'] as num).toInt(),
  units: const DecimalConverter().fromJson(json['units'] as Object),
  regularPay: const DecimalConverter().fromJson(json['regularPay'] as Object),
  overtimeHours: const DecimalConverter().fromJson(
    json['overtimeHours'] as Object,
  ),
  overtimeShifts: const DecimalConverter().fromJson(
    json['overtimeShifts'] as Object,
  ),
  otPay: const DecimalConverter().fromJson(json['otPay'] as Object),
  advances: const DecimalConverter().fromJson(json['advances'] as Object),
  deductions: const DecimalConverter().fromJson(json['deductions'] as Object),
  netPay: const DecimalConverter().fromJson(json['netPay'] as Object),
  paid: const DecimalConverter().fromJson(json['paid'] as Object),
  pending: const DecimalConverter().fromJson(json['pending'] as Object),
);

Map<String, dynamic> _$PayrollReportRowModelToJson(
  _PayrollReportRowModel instance,
) => <String, dynamic>{
  'employeeId': instance.employeeId,
  'employeeName': instance.employeeName,
  'weeks': instance.weeks,
  'units': const DecimalConverter().toJson(instance.units),
  'regularPay': const DecimalConverter().toJson(instance.regularPay),
  'overtimeHours': const DecimalConverter().toJson(instance.overtimeHours),
  'overtimeShifts': const DecimalConverter().toJson(instance.overtimeShifts),
  'otPay': const DecimalConverter().toJson(instance.otPay),
  'advances': const DecimalConverter().toJson(instance.advances),
  'deductions': const DecimalConverter().toJson(instance.deductions),
  'netPay': const DecimalConverter().toJson(instance.netPay),
  'paid': const DecimalConverter().toJson(instance.paid),
  'pending': const DecimalConverter().toJson(instance.pending),
};
