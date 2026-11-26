import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/advances/domain/entities/client_advance.dart';
import 'package:heavens_architecture/features/advances/domain/entities/employee_advance.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/cancel_employee_advance.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/pay_employee_advance.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/record_client_advance.dart';
import 'package:heavens_architecture/features/advances/presentation/providers/advances_providers.dart';
import 'package:heavens_architecture/features/advances/presentation/providers/advances_queries.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'advances_mutations.g.dart';

// Money writes. Each reports idle (data null), in flight (loading), success
// (data with the server's record) and failure (error is the Failure). No
// figure changes on screen until the server confirms; then every read that
// shows the money is invalidated. The key comes from the form, one per
// intent, so a retry of the same submit cannot post twice.

/// Records client cash received: project credit + cashbook inflow.
@riverpod
class RecordClientAdvanceController extends _$RecordClientAdvanceController {
  @override
  AsyncValue<ClientAdvance?> build() => const AsyncData(null);

  Future<void> record({
    required String projectId,
    required ClientAdvanceDraft draft,
    required IdempotencyKey key,
  }) async {
    state = const AsyncLoading();
    final result = await ref
        .read(recordClientAdvanceProvider)
        .call(
          RecordClientAdvanceParams(
            projectId: projectId,
            draft: draft,
            key: key,
          ),
        );
    if (!ref.mounted) return;
    result.fold((failure) => state = AsyncError(failure, StackTrace.current), (
      advance,
    ) {
      ref
        ..invalidate(clientAdvancesProvider(projectId))
        ..invalidate(advanceProjectSummaryProvider(projectId))
        ..invalidate(cashAccountsProvider);
      ref.read(ledgerRevisionProvider.notifier).bump();
      state = AsyncData(advance);
    });
  }

  void reset() => state = const AsyncData(null);
}

/// Pays a salary advance: cashbook outflow + employee open balance.
@riverpod
class PayEmployeeAdvanceController extends _$PayEmployeeAdvanceController {
  @override
  AsyncValue<EmployeeAdvance?> build() => const AsyncData(null);

  Future<void> pay({
    required String employeeId,
    required EmployeeAdvanceDraft draft,
    required IdempotencyKey key,
  }) async {
    state = const AsyncLoading();
    final result = await ref
        .read(payEmployeeAdvanceProvider)
        .call(
          PayEmployeeAdvanceParams(
            employeeId: employeeId,
            draft: draft,
            key: key,
          ),
        );
    if (!ref.mounted) return;
    result.fold((failure) => state = AsyncError(failure, StackTrace.current), (
      advance,
    ) {
      _invalidateEmployee(ref, employeeId);
      state = AsyncData(advance);
    });
  }

  void reset() => state = const AsyncData(null);
}

/// Cancels an open, unrecovered salary advance; the server reverses its
/// cash outflow. Not idempotent, so it is never retried automatically.
@riverpod
class CancelEmployeeAdvanceController
    extends _$CancelEmployeeAdvanceController {
  @override
  AsyncValue<EmployeeAdvance?> build() => const AsyncData(null);

  Future<void> cancel({
    required String employeeId,
    required String advanceId,
    required String reason,
  }) async {
    state = const AsyncLoading();
    final result = await ref
        .read(cancelEmployeeAdvanceProvider)
        .call(
          CancelEmployeeAdvanceParams(
            employeeId: employeeId,
            advanceId: advanceId,
            reason: reason,
          ),
        );
    if (!ref.mounted) return;
    result.fold((failure) => state = AsyncError(failure, StackTrace.current), (
      advance,
    ) {
      _invalidateEmployee(ref, employeeId);
      state = AsyncData(advance);
    });
  }

  void reset() => state = const AsyncData(null);
}

void _invalidateEmployee(Ref ref, String employeeId) {
  ref
    ..invalidate(employeeAdvancesProvider(employeeId))
    ..invalidate(advanceEmployeeProvider(employeeId))
    ..invalidate(advanceEmployeesProvider)
    ..invalidate(cashAccountsProvider);
  ref.read(ledgerRevisionProvider.notifier).bump();
}
