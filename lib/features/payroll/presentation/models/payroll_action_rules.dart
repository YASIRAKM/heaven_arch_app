import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_deduction.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_payment.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_detail.dart';

/// Which payroll actions to offer. These mirror the preconditions in
/// `PayrollService` only so the UI does not offer an action that cannot
/// succeed; the API enforces every one of them.
abstract final class PayrollActionRules {
  /// `/payroll` is `ManageOperations` (Owner, Administrator) in the API.
  static bool canManage(UserRole? role) =>
      role == UserRole.owner || role == UserRole.administrator;

  /// `ApproveAsync`: a Draft run with at least one Pending payment.
  static bool canApprove(PayrollRunDetail detail) =>
      detail.run.status == PayrollRunStatus.draft &&
      detail.payments.any((p) => p.status == PayrollPaymentStatus.pending);

  /// `GenerateAsync` adds missing employees only while the run is a Draft.
  static bool canAddMissingEmployees(PayrollRun run) =>
      run.status == PayrollRunStatus.draft;

  /// `MarkPaidAsync`: a Pending payment of an Approved run.
  static bool canMarkPaid(PayrollRun run, PayrollPayment payment) =>
      run.status == PayrollRunStatus.approved &&
      payment.status == PayrollPaymentStatus.pending;

  /// `CancelAsync`: a payment that is not Paid or Cancelled.
  static bool canCancel(PayrollPayment payment) =>
      payment.status == PayrollPaymentStatus.pending;

  /// `UpdateDeductionAsync` / `DeleteDeductionAsync`: not yet applied.
  static bool canChangeDeduction(PayrollDeduction deduction) =>
      !deduction.isApplied;
}
