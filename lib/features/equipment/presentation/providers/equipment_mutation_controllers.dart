import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_params.dart';
import 'package:heavens_architecture/features/equipment/presentation/providers/equipment_controllers.dart';
import 'package:heavens_architecture/features/equipment/presentation/providers/equipment_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'equipment_mutation_controllers.g.dart';

/// Everything in this feature that shows record data. Writes also move the
/// cashbook, vendor payable and project ledger; those screens belong to
/// other features and watch the core ledger revision bumped here.
void _invalidateEquipment(Ref ref, {String? expenseId}) {
  ref
    ..invalidate(expenseListControllerProvider)
    ..invalidate(equipmentCountsControllerProvider)
    ..invalidate(monthToDateOverheadsControllerProvider);
  ref.read(ledgerRevisionProvider.notifier).bump();
  if (expenseId != null) {
    ref.invalidate(expenseDetailControllerProvider(expenseId));
  }
}

/// Creates (idempotent) or corrects a record. Data holds the saved record
/// once the server confirms; null means nothing saved yet.
@riverpod
class AssetExpenseEditorController extends _$AssetExpenseEditorController {
  @override
  AsyncValue<AssetExpense?> build() => const AsyncData(null);

  Future<void> create({
    required AssetExpenseDraft draft,
    required IdempotencyKey idempotencyKey,
  }) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = await ref
        .read(createAssetExpenseProvider)
        .call(
          CreateAssetExpenseParams(
            draft: draft,
            idempotencyKey: idempotencyKey,
          ),
        );
    if (!ref.mounted) return;
    state = result.fold((failure) => AsyncError(failure, StackTrace.current), (
      record,
    ) {
      _invalidateEquipment(ref, expenseId: record.id);
      return AsyncData(record);
    });
  }

  Future<void> correct({
    required String expenseId,
    required AssetExpenseDraft draft,
  }) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = await ref
        .read(correctAssetExpenseProvider)
        .call(CorrectAssetExpenseParams(expenseId: expenseId, draft: draft));
    if (!ref.mounted) return;
    state = result.fold((failure) => AsyncError(failure, StackTrace.current), (
      record,
    ) {
      _invalidateEquipment(ref, expenseId: expenseId);
      return AsyncData(record);
    });
  }
}

/// Voids a record with a reason. Data is true once the server confirms.
@riverpod
class VoidAssetExpenseController extends _$VoidAssetExpenseController {
  @override
  AsyncValue<bool> build() => const AsyncData(false);

  Future<void> voidRecord({
    required String expenseId,
    required String reason,
  }) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = await ref
        .read(voidAssetExpenseProvider)
        .call(VoidAssetExpenseParams(expenseId: expenseId, reason: reason));
    if (!ref.mounted) return;
    state = result.fold((failure) => AsyncError(failure, StackTrace.current), (
      _,
    ) {
      _invalidateEquipment(ref, expenseId: expenseId);
      return const AsyncData(true);
    });
  }
}
