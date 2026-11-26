import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_action_result.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_deductions_controller.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'payroll_deduction_actions_controller.g.dart';

/// Deduction writes: create, update, delete. Same state shape as
/// `PayrollRunActionsController`.
@riverpod
class PayrollDeductionActionsController
    extends _$PayrollDeductionActionsController {
  @override
  AsyncValue<PayrollActionResult?> build() => const AsyncData(null);

  void reset() => state = const AsyncData(null);

  Future<void> create(PayrollDeductionInput input) => _run(
    () => ref.read(createPayrollDeductionProvider).call(input),
    const PayrollActionResult(PayrollActionKind.deductionCreated),
  );

  Future<void> update(UpdatePayrollDeductionParams params) => _run(
    () => ref.read(updatePayrollDeductionProvider).call(params),
    const PayrollActionResult(PayrollActionKind.deductionUpdated),
  );

  Future<void> delete(String deductionId) => _run(
    () => ref.read(deletePayrollDeductionProvider).call(deductionId),
    const PayrollActionResult(PayrollActionKind.deductionDeleted),
  );

  Future<void> _run<T>(
    FutureEither<T> Function() call,
    PayrollActionResult result,
  ) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final outcome = await call();
    if (!ref.mounted) return;
    state = outcome.fold(
      (failure) {
        // An applied deduction is refused with INVALID_STATE: the list is out
        // of date, so refresh it behind the dialog (`wiring.md`).
        if (failure is InvalidStateFailure || failure is BusinessRuleFailure) {
          ref.invalidate(payrollDeductionsControllerProvider);
        }
        return AsyncError(failure, StackTrace.current);
      },
      (_) {
        // Deductions are applied when a week is generated, so existing runs
        // do not change; only the deduction list is stale.
        ref.invalidate(payrollDeductionsControllerProvider);
        return AsyncData(result);
      },
    );
  }
}
