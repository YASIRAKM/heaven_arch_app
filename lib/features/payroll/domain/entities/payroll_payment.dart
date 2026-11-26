import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/labor_allocation.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';

part 'payroll_payment.freezed.dart';

/// One employee's line in a run (`PayrollPaymentDto`): an immutable snapshot
/// of the wage values and attendance used at generation.
@freezed
abstract class PayrollPayment with _$PayrollPayment {
  const factory PayrollPayment({
    required String id,
    required String payrollRunId,
    required String employeeId,
    required String employeeName,
    required PayrollWageType wageType,
    required Decimal dailyRate,
    required Decimal hourlyOtRate,
    required Decimal shiftOtRate,
    required Decimal payableUnits,
    required Decimal regularPay,
    required Decimal overtimeHours,
    required Decimal overtimeShifts,
    required Decimal otPay,
    required Decimal grossPay,
    required Decimal advances,
    required Decimal deductions,
    required Decimal netPay,
    required List<String> attendanceIds,
    required List<LaborAllocation> allocations,
    required PayrollPaymentStatus status,
    String? payee,
    String? calculationNotes,

    /// Date-only.
    DateTime? paidDate,
    DateTime? paidAtUtc,
    PayrollPaymentMode? paymentMode,
    String? cashAccountId,
    String? paymentReference,
    DateTime? cancelledAtUtc,
    String? cancelReason,
  }) = _PayrollPayment;
}
