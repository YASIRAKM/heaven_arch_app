import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';

part 'payroll_run.freezed.dart';

/// A weekly payroll run (`PayrollRunDto`). Totals are the server's, over
/// payments that are not cancelled.
@freezed
abstract class PayrollRun with _$PayrollRun {
  const factory PayrollRun({
    required String id,

    /// Date-only, inclusive.
    required DateTime weekStart,

    /// Date-only, inclusive.
    required DateTime weekEnd,
    required PayrollRunStatus status,
    required Decimal totalRegularPay,
    required Decimal totalOtPay,
    required Decimal totalAdvances,
    required Decimal totalDeductions,
    required Decimal totalNetPay,

    /// Payments that are not cancelled.
    required int paymentCount,
    required int paidCount,
    required DateTime generatedAtUtc,
    String? approvedByUserId,
    DateTime? approvedAtUtc,
    String? notes,
  }) = _PayrollRun;
}
