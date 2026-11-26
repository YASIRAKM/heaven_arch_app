import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/presentation/materials_permissions.dart';
import 'package:heavens_architecture/features/materials/presentation/models/bill_editor_values.dart';
import 'package:heavens_architecture/features/materials/presentation/pages/bill_editor_host.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/capture_detail_controller.dart';
import 'package:heavens_architecture/features/materials/presentation/widgets/bill_editor_dialog.dart';
import 'package:heavens_architecture/features/materials/presentation/widgets/editor_pending_dialog.dart';

/// Edits a capture's draft (`PUT /captures/{id}/review`). Starts from the
/// last reviewed draft, or the original extraction. Pops with `true` once
/// the server saved the review.
class CaptureReviewHost extends ConsumerWidget {
  const CaptureReviewHost({required this.capture, super.key});

  final Capture capture;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = captureDetailControllerProvider(capture.id);
    ref.listen(provider, (previous, next) {
      final isReview =
          ref.read(provider.notifier).action == CaptureAction.review;
      if (isReview && next.result != null && previous?.result == null) {
        Navigator.of(context).pop(true);
      }
    });
    void close() => Navigator.of(context).pop();
    final lookups = BillLookups.watch(ref);
    if (lookups.isLoading) {
      return EditorPendingDialog(
        title: 'Review capture draft',
        message: 'Loading choices',
        onClose: close,
      );
    }
    final state = ref.watch(provider);
    final isReview = ref.read(provider.notifier).action == CaptureAction.review;
    final base = capture.reviewed ?? capture.original;
    return BillEditorDialog(
      title: 'Review capture draft',
      subtitle:
          'Check the vendor, every line, charges and rounding against the '
          'source. Saving keeps the original extraction alongside.',
      note: capture.processingError,
      submitLabel: 'Save review',
      mode: BillEditorMode.captureReview,
      requireProject: MaterialsPermissions(
        ref.watch(currentUserRoleProvider),
      ).mustLinkProject,
      initial: base == null ? null : BillEditorValues.fromDraft(base),
      vendors: lookups.vendors,
      projects: lookups.projects,
      lookupError: lookups.error,
      isSubmitting: isReview && state.isRunning,
      failure: isReview ? state.failure : null,
      onCancel: close,
      onSubmit: (values) => unawaited(
        ref.read(provider.notifier).saveReview(values.toCaptureDraft(base)),
      ),
    );
  }
}
