import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_meta.dart';

part 'payroll_report.freezed.dart';

/// Payroll by employee for runs whose week ends in the period
/// (`PayrollReportDto`).
@freezed
abstract class PayrollReport with _$PayrollReport {
  const factory PayrollReport({
    required ReportMeta meta,
    required List<PayrollReportRow> rows,
    required Decimal totalRegular,
    required Decimal totalOt,
    required Decimal totalAdvances,
    required Decimal totalDeductions,
    required Decimal totalNet,
    required Decimal totalPaid,
    required Decimal totalPending,
  }) = _PayrollReport;
}

/// One employee's payroll totals (`PayrollReportRow`). Units, hours and
/// shifts are quantities, so they are decimals too.
@freezed
abstract class PayrollReportRow with _$PayrollReportRow {
  const factory PayrollReportRow({
    required String employeeId,
    required String employeeName,
    required int weeks,
    required Decimal units,
    required Decimal regularPay,
    required Decimal overtimeHours,
    required Decimal overtimeShifts,
    required Decimal otPay,
    required Decimal advances,
    required Decimal deductions,
    required Decimal netPay,
    required Decimal paid,
    required Decimal pending,
  }) = _PayrollReportRow;
}
