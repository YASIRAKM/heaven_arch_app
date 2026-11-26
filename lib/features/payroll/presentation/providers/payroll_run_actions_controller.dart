import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_action_result.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_providers.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_run_detail_controller.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_runs_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'payroll_run_actions_controller.g.dart';

/// Run and payment writes: generate, approve, mark paid, cancel.
///
/// State is idle (`AsyncData(null)`), in flight (`AsyncLoading`), confirmed
/// (`AsyncData(result)`) or failed (`AsyncError(Failure)`). Success is set
/// only after the server confirms; nothing is updated optimistically.
@riverpod
class PayrollRunActionsController extends _$PayrollRunActionsController {
  @override
  AsyncValue<PayrollActionResult?> build() => const AsyncData(null);

  /// Clears a previous result or failure before a new dialog opens.
  void reset() => state = const AsyncData(null);

  /// .NET `GenerateAsync` returns an Approved or Paid run for the week
  /// unchanged, so the result kind follows the status the server returned.
  Future<void> generate(GeneratePayrollParams params) => _run(
    () => ref.read(generatePayrollRunProvider).call(params),
    (detail) => PayrollActionResult(
      _generateKind(detail.run.status),
      runId: detail.run.id,
    ),
    (detail) => detail.run.id,
  );

  Future<void> approve(ApprovePayrollRunParams params) => _run(
    () => ref.read(approvePayrollRunProvider).call(params),
    (detail) =>
        PayrollActionResult(PayrollActionKind.approved, runId: detail.run.id),
    (detail) => detail.run.id,
    staleRunId: params.runId,
  );

  /// [runId] is the run the payment belongs to, refreshed when the server
  /// refuses the write because the run changed.
  Future<void> markPaid(
    MarkPayrollPaymentPaidParams params, {
    required String runId,
  }) => _run(
    () => ref.read(markPayrollPaymentPaidProvider).call(params),
    (payment) => PayrollActionResult(
      PayrollActionKind.markedPaid,
      runId: payment.payrollRunId,
    ),
    (payment) => payment.payrollRunId,
    staleRunId: runId,
  );

  /// [runId] is the run the payment belongs to; see [markPaid].
  Future<void> cancelPayment(
    CancelPayrollPaymentParams params, {
    required String runId,
  }) => _run(
    () => ref.read(cancelPayrollPaymentProvider).call(params),
    (payment) => PayrollActionResult(
      PayrollActionKind.paymentCancelled,
      runId: payment.payrollRunId,
    ),
    (payment) => payment.payrollRunId,
    staleRunId: runId,
  );

  Future<void> _run<T>(
    FutureEither<T> Function() call,
    PayrollActionResult Function(T value) toResult,
    String Function(T value) runIdOf, {
    String? staleRunId,
  }) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = await call();
    if (!ref.mounted) return;
    state = result.fold(
      (failure) {
        // `wiring.md`: an invalid state or business rule means the screen is
        // out of date, so show the server's message and refresh the record.
        if (failure is InvalidStateFailure || failure is BusinessRuleFailure) {
          ref.invalidate(payrollRunsControllerProvider);
          if (staleRunId != null) {
            ref.invalidate(payrollRunDetailControllerProvider(staleRunId));
          }
        }
        return AsyncError(failure, StackTrace.current);
      },
      (value) {
        _invalidateRun(runIdOf(value));
        return AsyncData(toResult(value));
      },
    );
  }

  /// Every payroll screen that shows the run. Cashbook, project ledger and
  /// employee advance screens belong to other features; they watch the core
  /// ledger revision, bumped here (fixes R2: stale project ledger).
  void _invalidateRun(String runId) {
    ref
      ..invalidate(payrollRunsControllerProvider)
      ..invalidate(payrollRunDetailControllerProvider(runId));
    ref.read(ledgerRevisionProvider.notifier).bump();
  }
}

PayrollActionKind _generateKind(PayrollRunStatus status) => switch (status) {
  PayrollRunStatus.draft => PayrollActionKind.generated,
  PayrollRunStatus.approved => PayrollActionKind.generateFoundApproved,
  PayrollRunStatus.paid => PayrollActionKind.generateFoundPaid,
  PayrollRunStatus.cancelled ||
  PayrollRunStatus.unknown => PayrollActionKind.generateFoundNotDraft,
};
