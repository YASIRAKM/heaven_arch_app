import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_view_data.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_view_mapper.dart';
import 'package:heavens_architecture/features/settlement/presentation/providers/settlement_mutations.dart';
import 'package:heavens_architecture/features/settlement/presentation/widgets/finalize_settlement_copy.dart';
import 'package:heavens_architecture/features/settlement/presentation/widgets/reopen_project_form.dart';
import 'package:heavens_architecture/features/settlement/presentation/widgets/start_settlement_form.dart';
import 'package:heavens_architecture/shared/widgets/module/form/confirm_action_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';

// The settlement write dialogs. Each binds one controller: it shows busy and
// failure state, keeps input on failure and closes only once the server
// confirms (`wiring.md`).

/// The failure a write controller reports, for the dialog's error display.
Failure? settlementFailureOf(AsyncValue<Object?> state) =>
    state is AsyncError<Object?> && state.error is Failure
    ? state.error as Failure
    : null;

/// The record a write controller confirmed in this transition.
T? confirmedSettlementWrite<T>(AsyncValue<T?>? previous, AsyncValue<T?> next) {
  if (previous == null || !previous.isLoading) return null;
  return next is AsyncData<T?> ? next.value : null;
}

/// "Start settlement": saves a draft for [project]. Returns the draft.
/// Not idempotent on the server, so the form's key is not sent.
Future<Settlement?> showStartSettlementDialog(
  BuildContext context,
  WidgetRef ref, {
  required SettlementProjectViewData project,
}) {
  ref.read(startSettlementControllerProvider.notifier).reset();
  final keyGenerator = ref.read(idempotencyKeyGeneratorProvider);
  final form = StartSettlementForm();
  return showRecordFormDialog<Settlement>(
    context: context,
    builder: (dialogContext) => Consumer(
      builder: (context, ref, _) {
        ref.listen(startSettlementControllerProvider, (previous, next) {
          final saved = confirmedSettlementWrite(previous, next);
          if (saved != null) Navigator.of(dialogContext).pop(saved);
        });
        final state = ref.watch(startSettlementControllerProvider);
        return RecordFormDialog(
          title: 'Start settlement',
          subtitle: '${project.clientName} · ${project.name}',
          note: StartSettlementForm.note,
          fields: form.fields,
          initialValues: form.initialValues(
            project: project,
            today: DateTime.now(),
          ),
          submitLabel: 'Save draft',
          keyGenerator: keyGenerator,
          isSubmitting: state.isLoading,
          failure: settlementFailureOf(state),
          onSubmit: (submission) {
            final date = submission.values.get(form.settlementDate);
            unawaited(
              ref
                  .read(startSettlementControllerProvider.notifier)
                  .submit(
                    projectId: project.id,
                    draft: CreateSettlementDraft(
                      settlementDate: date == null ? null : DateOnly.from(date),
                      notes: submission.values.get(StartSettlementForm.notes),
                    ),
                  ),
            );
          },
          onCancel: () => Navigator.of(dialogContext).pop(),
        );
      },
    ),
  );
}

/// Confirms finalizing [settlement]. One idempotency key per opening of
/// the dialog, reused for retries (kit `ConfirmActionDialog`).
Future<Settlement?> showFinalizeSettlementDialog(
  BuildContext context,
  WidgetRef ref, {
  required Settlement settlement,
}) {
  ref.read(finalizeSettlementControllerProvider.notifier).reset();
  final keyGenerator = ref.read(idempotencyKeyGeneratorProvider);
  final view = settlementViewData(settlement);
  return showDialog<Settlement>(
    context: context,
    builder: (dialogContext) => Consumer(
      builder: (context, ref, _) {
        ref.listen(finalizeSettlementControllerProvider, (previous, next) {
          final saved = confirmedSettlementWrite(previous, next);
          if (saved != null) Navigator.of(dialogContext).pop(saved);
        });
        final state = ref.watch(finalizeSettlementControllerProvider);
        return ConfirmActionDialog(
          title: FinalizeSettlementCopy.title,
          message: FinalizeSettlementCopy.message(view),
          summary: FinalizeSettlementCopy.summary(view),
          confirmLabel: FinalizeSettlementCopy.confirmLabel,
          keyGenerator: keyGenerator,
          isSubmitting: state.isLoading,
          failure: settlementFailureOf(state),
          onConfirm: (key) => unawaited(
            ref
                .read(finalizeSettlementControllerProvider.notifier)
                .finalize(settlement: settlement, key: key),
          ),
          onCancel: () => Navigator.of(dialogContext).pop(),
        );
      },
    ),
  );
}

/// "Reopen project" with an audited reason (Owner only). Returns the
/// reopened project. Not idempotent; the form's key is not sent.
Future<Project?> showReopenProjectDialog(
  BuildContext context,
  WidgetRef ref, {
  required String projectId,
  required String projectName,
}) {
  ref.read(reopenSettlementProjectControllerProvider.notifier).reset();
  final keyGenerator = ref.read(idempotencyKeyGeneratorProvider);
  return showRecordFormDialog<Project>(
    context: context,
    builder: (dialogContext) => Consumer(
      builder: (context, ref, _) {
        ref.listen(reopenSettlementProjectControllerProvider, (previous, next) {
          final saved = confirmedSettlementWrite(previous, next);
          if (saved != null) Navigator.of(dialogContext).pop(saved);
        });
        final state = ref.watch(reopenSettlementProjectControllerProvider);
        return RecordFormDialog(
          title: 'Reopen project',
          subtitle: projectName,
          note: ReopenProjectForm.note,
          fields: ReopenProjectForm.fields,
          submitLabel: 'Reopen project',
          keyGenerator: keyGenerator,
          isSubmitting: state.isLoading,
          failure: settlementFailureOf(state),
          onSubmit: (submission) => unawaited(
            ref
                .read(reopenSettlementProjectControllerProvider.notifier)
                .reopen(
                  projectId: projectId,
                  reason:
                      submission.values.get(ReopenProjectForm.reason)?.trim() ??
                      '',
                ),
          ),
          onCancel: () => Navigator.of(dialogContext).pop(),
        );
      },
    ),
  );
}
