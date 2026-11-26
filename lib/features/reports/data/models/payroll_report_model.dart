import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/reports/data/models/report_meta_model.dart';
import 'package:heavens_architecture/features/reports/domain/entities/payroll_report.dart';

part 'payroll_report_model.freezed.dart';
part 'payroll_report_model.g.dart';

/// Wire form of `PayrollReportDto`.
@freezed
abstract class PayrollReportModel with _$PayrollReportModel {
  const factory PayrollReportModel({
    required ReportMetaModel meta,
    required List<PayrollReportRowModel> rows,
    @DecimalConverter() required Decimal totalRegular,
    @DecimalConverter() required Decimal totalOt,
    @DecimalConverter() required Decimal totalAdvances,
    @DecimalConverter() required Decimal totalDeductions,
    @DecimalConverter() required Decimal totalNet,
    @DecimalConverter() required Decimal totalPaid,
    @DecimalConverter() required Decimal totalPending,
  }) = _PayrollReportModel;

  const PayrollReportModel._();

  factory PayrollReportModel.fromJson(Map<String, dynamic> json) =>
      _$PayrollReportModelFromJson(json);

  PayrollReport toEntity() => PayrollReport(
    meta: meta.toEntity(),
    rows: [for (final row in rows) row.toEntity()],
    totalRegular: totalRegular,
    totalOt: totalOt,
    totalAdvances: totalAdvances,
    totalDeductions: totalDeductions,
    totalNet: totalNet,
    totalPaid: totalPaid,
    totalPending: totalPending,
  );
}

/// Wire form of `PayrollReportRow`.
@freezed
abstract class PayrollReportRowModel with _$PayrollReportRowModel {
  const factory PayrollReportRowModel({
    required String employeeId,
    required String employeeName,
    required int weeks,
    @DecimalConverter() required Decimal units,
    @DecimalConverter() required Decimal regularPay,
    @DecimalConverter() required Decimal overtimeHours,
    @DecimalConverter() required Decimal overtimeShifts,
    @DecimalConverter() required Decimal otPay,
    @DecimalConverter() required Decimal advances,
    @DecimalConverter() required Decimal deductions,
    @DecimalConverter() required Decimal netPay,
    @DecimalConverter() required Decimal paid,
    @DecimalConverter() required Decimal pending,
  }) = _PayrollReportRowModel;

  const PayrollReportRowModel._();

  factory PayrollReportRowModel.fromJson(Map<String, dynamic> json) =>
      _$PayrollReportRowModelFromJson(json);

  PayrollReportRow toEntity() => PayrollReportRow(
    employeeId: employeeId,
    employeeName: employeeName,
    weeks: weeks,
    units: units,
    regularPay: regularPay,
    overtimeHours: overtimeHours,
    overtimeShifts: overtimeShifts,
    otPay: otPay,
    advances: advances,
    deductions: deductions,
    netPay: netPay,
    paid: paid,
    pending: pending,
  );
}
