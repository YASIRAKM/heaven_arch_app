import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';

part 'payroll_params.freezed.dart';

/// `GET /payroll/weeks`: runs overlapping [from]..[to], optionally one
/// [status]. The endpoint has no free-text search.
@freezed
abstract class ListPayrollRunsParams with _$ListPayrollRunsParams {
  const factory ListPayrollRunsParams({
    @Default(PageRequest()) PageRequest page,
    DateTime? from,
    DateTime? to,
    PayrollRunStatus? status,
  }) = _ListPayrollRunsParams;
}

/// `POST /payroll/weeks/generate`. [weekStart] may be any date in the week;
/// the server resolves the business week containing it. Null or empty
/// [employeeIds] means every active employee.
@freezed
abstract class GeneratePayrollParams with _$GeneratePayrollParams {
  const factory GeneratePayrollParams({
    required DateTime weekStart,
    required IdempotencyKey idempotencyKey,
    List<String>? employeeIds,
    String? notes,
  }) = _GeneratePayrollParams;
}

/// `POST /payroll/runs/{runId}/approve`.
@freezed
abstract class ApprovePayrollRunParams with _$ApprovePayrollRunParams {
  const factory ApprovePayrollRunParams({
    required String runId,
    required IdempotencyKey idempotencyKey,
  }) = _ApprovePayrollRunParams;
}

/// `POST /payroll/payments/{paymentId}/mark-paid`. A null [paidDate] means the
/// business's today; a null [cashAccountId] means the default account. Both
/// defaults are the server's.
@freezed
abstract class MarkPayrollPaymentPaidParams
    with _$MarkPayrollPaymentPaidParams {
  const factory MarkPayrollPaymentPaidParams({
    required String paymentId,
    required PayrollPaymentMode mode,
    required IdempotencyKey idempotencyKey,
    DateTime? paidDate,
    String? cashAccountId,
    String? paymentReference,
  }) = _MarkPayrollPaymentPaidParams;
}

/// `POST /payroll/payments/{paymentId}/cancel`.
@freezed
abstract class CancelPayrollPaymentParams with _$CancelPayrollPaymentParams {
  const factory CancelPayrollPaymentParams({
    required String paymentId,
    required String reason,
  }) = _CancelPayrollPaymentParams;
}

/// `GET /payroll/deductions`.
@freezed
abstract class ListPayrollDeductionsParams with _$ListPayrollDeductionsParams {
  const factory ListPayrollDeductionsParams({
    @Default(PageRequest()) PageRequest page,
    String? employeeId,
    DateTime? from,
    DateTime? to,
  }) = _ListPayrollDeductionsParams;
}

/// The body of `POST` and `PUT /payroll/deductions` (`PayrollDeductionRequest`).
@freezed
abstract class PayrollDeductionInput with _$PayrollDeductionInput {
  const factory PayrollDeductionInput({
    required String employeeId,
    required DateTime deductionDate,
    required Decimal amount,
    required String reason,
    required bool isApproved,
  }) = _PayrollDeductionInput;
}

/// `PUT /payroll/deductions/{deductionId}`.
@freezed
abstract class UpdatePayrollDeductionParams
    with _$UpdatePayrollDeductionParams {
  const factory UpdatePayrollDeductionParams({
    required String deductionId,
    required PayrollDeductionInput input,
  }) = _UpdatePayrollDeductionParams;
}

/// `POST /exports` with `reportType: PayrollRun, format: Pdf`: the run's PDF
/// (wage slips), the same document as `GET /payroll/runs/{runId}/pdf`.
/// Idempotent with [idempotencyKey].
@freezed
abstract class ExportPayrollRunPdfParams with _$ExportPayrollRunPdfParams {
  const factory ExportPayrollRunPdfParams({
    required String runId,
    required IdempotencyKey idempotencyKey,
  }) = _ExportPayrollRunPdfParams;
}
