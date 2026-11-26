import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/reopen_project.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';
import 'package:heavens_architecture/features/settlement/domain/usecases/create_settlement.dart';
import 'package:heavens_architecture/features/settlement/domain/usecases/finalize_settlement.dart';
import 'package:heavens_architecture/features/settlement/presentation/providers/settlement_projects_link.dart';
import 'package:heavens_architecture/features/settlement/presentation/providers/settlement_providers.dart';
import 'package:heavens_architecture/features/settlement/presentation/providers/settlement_queries.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settlement_mutations.g.dart';

// Settlement writes. Each reports idle (data null), in flight (loading),
// success (data with the server's record) and failure (error is the
// Failure). Nothing changes on screen until the server confirms; then every
// read that shows the project's settlement or status is invalidated, here
// and in the projects module.

void _invalidateProject(Ref ref, String projectId) {
  ref
    ..invalidate(projectSettlementPreviewProvider(projectId))
    ..invalidate(projectSettlementHistoryProvider(projectId))
    ..invalidate(settlementProjectProvider(projectId))
    ..invalidate(settlementProjectsProvider)
    ..invalidate(settlementDetailProvider);
  ProjectsSettlementRefresh.afterProjectStatusChanged(ref);
  ref.read(ledgerRevisionProvider.notifier).bump();
}

/// Saves a draft snapshot (not idempotent; never retried).
@riverpod
class StartSettlementController extends _$StartSettlementController {
  @override
  AsyncValue<Settlement?> build() => const AsyncData(null);

  Future<void> submit({
    required String projectId,
    required CreateSettlementDraft draft,
  }) async {
    state = const AsyncLoading();
    final result = await ref
        .read(createSettlementProvider)
        .call(CreateSettlementParams(projectId: projectId, draft: draft));
    if (!ref.mounted) return;
    result.fold((failure) => state = AsyncError(failure, StackTrace.current), (
      settlement,
    ) {
      ref
        ..invalidate(projectSettlementPreviewProvider(projectId))
        ..invalidate(projectSettlementHistoryProvider(projectId))
        ..invalidate(settlementDetailProvider);
      ProjectsSettlementRefresh.afterDraftSaved(ref);
      state = AsyncData(settlement);
    });
  }

  void reset() => state = const AsyncData(null);
}

/// Finalizes a draft and closes its project (idempotent with the key).
@riverpod
class FinalizeSettlementController extends _$FinalizeSettlementController {
  @override
  AsyncValue<Settlement?> build() => const AsyncData(null);

  Future<void> finalize({
    required Settlement settlement,
    required IdempotencyKey key,
  }) async {
    final id = settlement.id;
    if (id == null) return;
    state = const AsyncLoading();
    final result = await ref
        .read(finalizeSettlementProvider)
        .call(FinalizeSettlementParams(settlementId: id, key: key));
    if (!ref.mounted) return;
    result.fold(
      (failure) {
        // INVALID_STATE / PROJECT_CLOSED mean the record changed on the
        // server; show the message and refresh what is on screen.
        _invalidateProject(ref, settlement.projectId);
        state = AsyncError(failure, StackTrace.current);
      },
      (finalized) {
        _invalidateProject(ref, settlement.projectId);
        state = AsyncData(finalized);
      },
    );
  }

  void reset() => state = const AsyncData(null);
}

/// Reopens a closed project with an audited reason (Owner only; not
/// idempotent; never retried).
@riverpod
class ReopenSettlementProjectController
    extends _$ReopenSettlementProjectController {
  @override
  AsyncValue<Project?> build() => const AsyncData(null);

  Future<void> reopen({
    required String projectId,
    required String reason,
  }) async {
    state = const AsyncLoading();
    final result = await ref
        .read(settlementProjectReopenerProvider)
        .call(ReopenProjectParams(projectId: projectId, reason: reason));
    if (!ref.mounted) return;
    result.fold((failure) => state = AsyncError(failure, StackTrace.current), (
      project,
    ) {
      _invalidateProject(ref, projectId);
      state = AsyncData(project);
    });
  }

  void reset() => state = const AsyncData(null);
}
