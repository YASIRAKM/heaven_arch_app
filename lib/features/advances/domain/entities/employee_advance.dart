import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_enums.dart';

part 'employee_advance.freezed.dart';

/// A salary advance paid to an employee (`EmployeeAdvanceDto`). Paying one
/// is a cashbook outflow; the next generated payroll recovers it
/// ([recoveredInPaymentId]). It is never project credit.
@freezed
abstract class EmployeeAdvance with _$EmployeeAdvance {
  const factory EmployeeAdvance({
    required String id,
    required String employeeId,
    required DateTime advanceDate,
    required Decimal amount,
    required AdvanceStatus status,
    required String cashAccountId,
    required DateTime createdAtUtc,
    String? reason,
    String? recoveredInPaymentId,
  }) = _EmployeeAdvance;

  const EmployeeAdvance._();

  /// Mirrors `EmployeeService.CancelAdvanceAsync`: only an open advance that
  /// payroll has not recovered can be cancelled. The server decides.
  bool get isCancellable =>
      status == AdvanceStatus.open && recoveredInPaymentId == null;

  /// `PayrollService` links an open advance to a payment when payroll is
  /// generated but marks it `Recovered` only when that payment is marked
  /// paid (cancelling the payment unlinks it). Until then the advance is
  /// still open, yet no longer cancellable.
  bool get isInPendingPayroll =>
      status == AdvanceStatus.open && recoveredInPaymentId != null;
}

/// The fields of a new salary advance (`EmployeeAdvanceRequest`). A null
/// [cashAccountId] lets the server use the business's default account.
@freezed
abstract class EmployeeAdvanceDraft with _$EmployeeAdvanceDraft {
  const factory EmployeeAdvanceDraft({
    required DateTime advanceDate,
    required Decimal amount,
    String? reason,
    String? cashAccountId,
  }) = _EmployeeAdvanceDraft;
}
