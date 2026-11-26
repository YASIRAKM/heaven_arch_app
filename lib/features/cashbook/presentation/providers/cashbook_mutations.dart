import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cash_account.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_inputs.dart';
import 'package:heavens_architecture/features/cashbook/domain/usecases/add_manual_cash_entry.dart';
import 'package:heavens_architecture/features/cashbook/domain/usecases/reconcile_cash_entries.dart';
import 'package:heavens_architecture/features/cashbook/domain/usecases/transfer_cash.dart';
import 'package:heavens_architecture/features/cashbook/domain/usecases/update_cash_account.dart';
import 'package:heavens_architecture/features/cashbook/presentation/providers/cashbook_providers.dart';
import 'package:heavens_architecture/features/cashbook/presentation/providers/cashbook_queries.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'cashbook_mutations.g.dart';

// Cashbook writes. Each reports idle (data null), in flight (loading),
// success (data with the server's answer) and failure (error is the
// Failure). No figure changes on screen until the server confirms; then
// every read that shows the money is invalidated: every cashbook period
// (any write can change any period's totals) and the account balances.

void _invalidateMoney(Ref ref) {
  ref
    ..invalidate(cashbookProvider)
    ..invalidate(cashbookAccountsProvider);
  // Other modules (project ledger, reports) show these movements too.
  ref.read(ledgerRevisionProvider.notifier).bump();
}

/// Records a manual cash movement (idempotent).
@riverpod
class CashEntryController extends _$CashEntryController {
  @override
  AsyncValue<CashbookEntry?> build() => const AsyncData(null);

  Future<void> submit({
    required ManualCashEntryDraft draft,
    required IdempotencyKey key,
  }) async {
    state = const AsyncLoading();
    final result = await ref
        .read(addManualCashEntryProvider)
        .call(AddManualCashEntryParams(draft: draft, key: key));
    if (!ref.mounted) return;
    result.fold((failure) => state = AsyncError(failure, StackTrace.current), (
      entry,
    ) {
      _invalidateMoney(ref);
      state = AsyncData(entry);
    });
  }

  void reset() => state = const AsyncData(null);
}

/// Moves money between two own accounts (idempotent).
@riverpod
class CashTransferController extends _$CashTransferController {
  @override
  AsyncValue<List<CashbookEntry>?> build() => const AsyncData(null);

  Future<void> submit({
    required CashTransferDraft draft,
    required IdempotencyKey key,
  }) async {
    state = const AsyncLoading();
    final result = await ref
        .read(transferCashProvider)
        .call(TransferCashParams(draft: draft, key: key));
    if (!ref.mounted) return;
    result.fold((failure) => state = AsyncError(failure, StackTrace.current), (
      entries,
    ) {
      _invalidateMoney(ref);
      state = AsyncData(entries);
    });
  }

  void reset() => state = const AsyncData(null);
}

/// Marks entries reconciled or unreconciled. Not idempotent on the server,
/// so it is never retried automatically. Data is the updated count.
@riverpod
class CashReconcileController extends _$CashReconcileController {
  @override
  AsyncValue<int?> build() => const AsyncData(null);

  Future<void> reconcile({
    required List<String> entryIds,
    required bool reconciled,
  }) async {
    state = const AsyncLoading();
    final result = await ref
        .read(reconcileCashEntriesProvider)
        .call(
          ReconcileCashEntriesParams(
            entryIds: entryIds,
            reconciled: reconciled,
          ),
        );
    if (!ref.mounted) return;
    result.fold((failure) => state = AsyncError(failure, StackTrace.current), (
      updated,
    ) {
      ref.invalidate(cashbookProvider);
      state = AsyncData(updated);
    });
  }

  void reset() => state = const AsyncData(null);
}

/// Adds or edits a cash account. Not idempotent; never retried.
@riverpod
class CashAccountFormController extends _$CashAccountFormController {
  @override
  AsyncValue<CashAccount?> build() => const AsyncData(null);

  /// Creates when [accountId] is null, otherwise updates that account.
  Future<void> save({
    required CashAccountDraft draft,
    String? accountId,
  }) async {
    state = const AsyncLoading();
    final result = accountId == null
        ? await ref.read(createCashAccountProvider).call(draft)
        : await ref
              .read(updateCashAccountProvider)
              .call(
                UpdateCashAccountParams(accountId: accountId, draft: draft),
              );
    if (!ref.mounted) return;
    result.fold((failure) => state = AsyncError(failure, StackTrace.current), (
      account,
    ) {
      _invalidateMoney(ref);
      state = AsyncData(account);
    });
  }

  void reset() => state = const AsyncData(null);
}
