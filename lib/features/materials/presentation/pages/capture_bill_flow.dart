import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_state.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/presentation/capture_action_rules.dart';
import 'package:heavens_architecture/features/materials/presentation/materials_labels.dart';
import 'package:heavens_architecture/features/materials/presentation/materials_permissions.dart';
import 'package:heavens_architecture/features/materials/presentation/pages/bill_editor_host.dart';
import 'package:heavens_architecture/features/materials/presentation/pages/capture_confirm_host.dart';
import 'package:heavens_architecture/features/materials/presentation/pages/capture_reject_host.dart';
import 'package:heavens_architecture/features/materials/presentation/pages/capture_review_host.dart';
import 'package:heavens_architecture/features/materials/presentation/pages/file_capture_host.dart';
import 'package:heavens_architecture/features/materials/presentation/pages/voice_capture_host.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/bill_form_controller.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/capture_detail_controller.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/file_capture_controller.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/materials_list_providers.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/voice_capture_controller.dart';
import 'package:heavens_architecture/features/materials/presentation/widgets/capture_draft_section.dart';
import 'package:heavens_architecture/features/materials/presentation/widgets/capture_mode_dialog.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/loading_state.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/module_dialog_frame.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// How the user chose to create a bill.
enum CaptureBillMode { manual, voice, photos, pdf }

/// Outcome returned by [showCaptureBillFlow].
@immutable
final class CaptureBillOutcome {
  const CaptureBillOutcome.manualBill(this.bill) : capture = null;

  const CaptureBillOutcome.capture(this.capture) : bill = null;

  final MaterialBill? bill;
  final Capture? capture;
}

/// Runs the shared 4-mode bill creation flow (`Manual entry`, `Voice`,
/// `Photos`, `PDF`). When [reviewInPlace] is true (e.g. from Project Workspace),
/// created captures open directly in an in-place review/confirm modal without
/// navigating away from the caller.
Future<CaptureBillOutcome?> showCaptureBillFlow(
  BuildContext context,
  WidgetRef ref, {
  String? initialProjectId,
  bool reviewInPlace = false,
}) async {
  final choice = await showRecordFormDialog<CaptureBillMode>(
    context: context,
    builder: (dialogContext) => CaptureModeDialog(
      onManual: () => Navigator.of(dialogContext).pop(CaptureBillMode.manual),
      onVoice: () => Navigator.of(dialogContext).pop(CaptureBillMode.voice),
      onPhotos: () => Navigator.of(dialogContext).pop(CaptureBillMode.photos),
      onPdf: () => Navigator.of(dialogContext).pop(CaptureBillMode.pdf),
      onCancel: () => Navigator.of(dialogContext).pop(),
    ),
  );
  if (!context.mounted || choice == null) return null;

  switch (choice) {
    case CaptureBillMode.manual:
      ref.invalidate(billFormControllerProvider);
      final saved = await showRecordFormDialog<MaterialBill>(
        context: context,
        builder: (_) => BillEditorHost(initialProjectId: initialProjectId),
      );
      return saved == null ? null : CaptureBillOutcome.manualBill(saved);

    case CaptureBillMode.voice:
      ref.invalidate(voiceCaptureControllerProvider);
      final capture = await showRecordFormDialog<Capture>(
        context: context,
        builder: (_) => VoiceCaptureHost(initialProjectId: initialProjectId),
      );
      if (!context.mounted || capture == null) return null;
      return _finishCapture(
        context,
        ref,
        capture: capture,
        reviewInPlace: reviewInPlace,
      );

    case CaptureBillMode.photos:
      return _runFileCapture(
        context,
        ref,
        kind: FileCaptureKind.photos,
        initialProjectId: initialProjectId,
        reviewInPlace: reviewInPlace,
      );

    case CaptureBillMode.pdf:
      return _runFileCapture(
        context,
        ref,
        kind: FileCaptureKind.pdf,
        initialProjectId: initialProjectId,
        reviewInPlace: reviewInPlace,
      );
  }
}

Future<CaptureBillOutcome?> _runFileCapture(
  BuildContext context,
  WidgetRef ref, {
  required FileCaptureKind kind,
  required String? initialProjectId,
  required bool reviewInPlace,
}) async {
  ref.invalidate(fileCaptureControllerProvider(kind));
  final capture = await showRecordFormDialog<Capture>(
    context: context,
    builder: (_) =>
        FileCaptureHost(kind: kind, initialProjectId: initialProjectId),
  );
  if (!context.mounted || capture == null) return null;
  return _finishCapture(
    context,
    ref,
    capture: capture,
    reviewInPlace: reviewInPlace,
  );
}

Future<CaptureBillOutcome> _finishCapture(
  BuildContext context,
  WidgetRef ref, {
  required Capture capture,
  required bool reviewInPlace,
}) async {
  if (!reviewInPlace || !context.mounted) {
    return CaptureBillOutcome.capture(capture);
  }
  final updated = await showRecordFormDialog<Capture>(
    context: context,
    builder: (_) => _InPlaceCaptureReviewDialog(initialCapture: capture),
  );
  return CaptureBillOutcome.capture(updated ?? capture);
}

class _InPlaceCaptureReviewDialog extends ConsumerWidget {
  const _InPlaceCaptureReviewDialog({required this.initialCapture});

  final Capture initialCapture;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final captureId = initialCapture.id;
    final controller = captureDetailControllerProvider(captureId);
    ref.listen(controller, (previous, next) {
      final action = ref.read(controller.notifier).action;
      if (action != CaptureAction.reprocess) return;
      if (next.result != null && previous?.result == null) {
        context.showSnackBar('Reprocessing finished. Check the updated draft.');
      } else if (next.failure case final failure?
          when previous?.failure == null) {
        context.showSnackBar(failureMessage(failure));
      }
    });

    final permissions = MaterialsPermissions(
      ref.watch(currentUserRoleProvider),
    );
    final captureAsync = ref.watch(captureDetailProvider(captureId));
    final current = captureAsync.value ?? initialCapture;
    final mutation = ref.watch(controller);
    final busy = mutation.isRunning;
    final vendors = ref.watch(materialVendorOptionsProvider).value ?? const [];
    final projects =
        ref.watch(materialProjectOptionsProvider).value ?? const [];
    final vendorNames = {for (final v in vendors) v.id: v.name};
    final projectNames = {for (final p in projects) p.id: p.name};
    final rules = CaptureActionRules(current, permissions);
    final draft = current.reviewed ?? current.original;

    Future<bool> openSubDialog(Widget dialog) async {
      ref.read(controller.notifier).reset();
      final done = await showRecordFormDialog<bool>(
        context: context,
        builder: (_) => dialog,
      );
      final ok = done ?? false;
      if (ok) {
        ref.invalidate(captureDetailProvider(captureId));
      }
      return ok;
    }

    void close([Capture? result]) =>
        Navigator.of(context).pop<Capture>(result ?? current);

    return ModuleDialogFrame(
      title: 'Capture review · ${current.mode.label}',
      subtitle:
          'Review the suggested draft and confirm to post to this project.',
      maxWidth: 680,
      busy: busy,
      onClose: close,
      actions: [
        OutlinedButton(
          onPressed: busy ? null : close,
          child: const Text('Close'),
        ),
        if (rules.canReview)
          OutlinedButton.icon(
            onPressed: busy
                ? null
                : () => unawaited(
                    openSubDialog(CaptureReviewHost(capture: current)),
                  ),
            icon: const Icon(LucideIcons.pencil, size: 15),
            label: const Text('Review draft'),
          ),
        if (rules.showConfirm)
          FilledButton.icon(
            onPressed: busy || rules.confirmBlockedReason != null
                ? null
                : () async {
                    final confirmed = await openSubDialog(
                      CaptureConfirmHost(
                        capture: current,
                        vendorName:
                            vendorNames[current.reviewed?.vendorId] ??
                            current.reviewed?.vendorName,
                        projectName: projectNames[current.reviewed?.projectId],
                      ),
                    );
                    if (confirmed && context.mounted) {
                      close(
                        ref.read(captureDetailProvider(captureId)).value ??
                            current.copyWith(state: CaptureState.confirmed),
                      );
                    }
                  },
            icon: const Icon(LucideIcons.circleCheck, size: 15),
            label: const Text('Confirm & post'),
          ),
      ],
      child: captureAsync.isLoading && captureAsync.value == null
          ? const SizedBox(
              height: 160,
              child: LoadingState(message: 'Loading capture draft…'),
            )
          : captureAsync.hasError && captureAsync.value == null
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 12,
              children: [
                Callout(
                  message:
                      'Could not load capture: ${asyncErrorMessage(captureAsync.error)}',
                  tone: CalloutTone.danger,
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: OutlinedButton.icon(
                    onPressed: () =>
                        ref.invalidate(captureDetailProvider(captureId)),
                    icon: const Icon(LucideIcons.refreshCw, size: 15),
                    label: const Text('Retry'),
                  ),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 12,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    StatusBadge(
                      label: current.state.label,
                      tone: current.state.tone,
                    ),
                    if (rules.canReprocess)
                      TextButton.icon(
                        onPressed: busy
                            ? null
                            : () {
                                ref.read(controller.notifier).reset();
                                unawaited(
                                  ref.read(controller.notifier).reprocess(),
                                );
                              },
                        icon: const Icon(LucideIcons.refreshCw, size: 14),
                        label: const Text('Reprocess'),
                      ),
                    if (rules.canReject)
                      TextButton.icon(
                        onPressed: busy
                            ? null
                            : () async {
                                final rejected = await openSubDialog(
                                  CaptureRejectHost(captureId: captureId),
                                );
                                if (rejected && context.mounted) {
                                  close(
                                    current.copyWith(
                                      state: CaptureState.rejected,
                                    ),
                                  );
                                }
                              },
                        icon: const Icon(LucideIcons.ban, size: 14),
                        label: const Text('Reject'),
                      ),
                  ],
                ),
                if (current.processingError case final err?)
                  Callout(message: err, tone: CalloutTone.warning),
                if (current.rejectReason case final reason?)
                  Callout(
                    message: 'Rejected: $reason',
                    tone: CalloutTone.danger,
                  ),
                if (rules.confirmBlockedReason case final blocked?
                    when rules.showConfirm)
                  Callout(message: blocked),
                if (current.transcript case final transcript?
                    when transcript.trim().isNotEmpty)
                  Callout(message: 'Transcript: $transcript'),
                if (draft != null)
                  CaptureDraftSection(
                    title: current.reviewed != null
                        ? 'Reviewed draft'
                        : 'Suggested draft',
                    draft: draft,
                    vendorName: vendorNames[draft.vendorId] ?? draft.vendorName,
                    projectName: projectNames[draft.projectId],
                  )
                else
                  const Callout(
                    message:
                        'No structured lines were extracted yet. Use Review draft to fill in vendor, lines, and amounts manually.',
                  ),
              ],
            ),
    );
  }
}
