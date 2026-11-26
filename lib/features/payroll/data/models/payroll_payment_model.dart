import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/data/models/labor_allocation_model.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_wire.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_payment.dart';

part 'payroll_payment_model.freezed.dart';
part 'payroll_payment_model.g.dart';

/// Wire shape of `PayrollPaymentDto`.
@freezed
abstract class PayrollPaymentModel with _$PayrollPaymentModel {
  const factory PayrollPaymentModel({
    required String id,
    required String payrollRunId,
    required String employeeId,
    required String employeeName,
    required String wageType,
    @DecimalConverter() required Decimal dailyRate,
    @DecimalConverter() required Decimal hourlyOtRate,
    @DecimalConverter() required Decimal shiftOtRate,
    @DecimalConverter() required Decimal payableUnits,
    @DecimalConverter() required Decimal regularPay,
    @DecimalConverter() required Decimal overtimeHours,
    @DecimalConverter() required Decimal overtimeShifts,
    @DecimalConverter() required Decimal otPay,
    @DecimalConverter() required Decimal grossPay,
    @DecimalConverter() required Decimal advances,
    @DecimalConverter() required Decimal deductions,
    @DecimalConverter() required Decimal netPay,
    required List<String> attendanceIds,
    required List<LaborAllocationModel> allocations,
    required String status,
    String? payee,
    String? calculationNotes,
    @NullableDateOnlyConverter() DateTime? paidDate,
    @NullableUtcDateTimeConverter() DateTime? paidAtUtc,
    String? paymentMode,
    String? cashAccountId,
    String? paymentReference,
    @NullableUtcDateTimeConverter() DateTime? cancelledAtUtc,
    String? cancelReason,
  }) = _PayrollPaymentModel;

  const PayrollPaymentModel._();

  factory PayrollPaymentModel.fromJson(Json json) =>
      _$PayrollPaymentModelFromJson(json);

  PayrollPayment toEntity() => PayrollPayment(
    id: id,
    payrollRunId: payrollRunId,
    employeeId: employeeId,
    employeeName: employeeName,
    wageType: PayrollWire.wageType(wageType),
    dailyRate: dailyRate,
    hourlyOtRate: hourlyOtRate,
    shiftOtRate: shiftOtRate,
    payee: payee,
    payableUnits: payableUnits,
    regularPay: regularPay,
    overtimeHours: overtimeHours,
    overtimeShifts: overtimeShifts,
    otPay: otPay,
    grossPay: grossPay,
    advances: advances,
    deductions: deductions,
    netPay: netPay,
    calculationNotes: calculationNotes,
    attendanceIds: List.unmodifiable(attendanceIds),
    allocations: List.unmodifiable(allocations.map((a) => a.toEntity())),
    status: PayrollWire.paymentStatus(status),
    paidDate: paidDate,
    paidAtUtc: paidAtUtc,
    paymentMode: PayrollWire.paymentMode(paymentMode),
    cashAccountId: cashAccountId,
    paymentReference: paymentReference,
    cancelledAtUtc: cancelledAtUtc,
    cancelReason: cancelReason,
  );
}
