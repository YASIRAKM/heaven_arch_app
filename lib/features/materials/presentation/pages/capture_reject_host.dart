import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/capture_detail_controller.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';

/// `RejectCaptureRequestValidator`: reason required, at most 500 characters.
const captureRejectReason = TextAreaFieldSpec(
  key: 'reason',
  label: 'Reason',
  required: true,
  maxLength: 500,
);

/// Asks for the reason and rejects the capture. Pops with `true` once the
/// server confirms.
class CaptureRejectHost extends ConsumerWidget {
  const CaptureRejectHost({required this.captureId, super.key});

  final String captureId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = captureDetailControllerProvider(captureId);
    ref.listen(provider, (previous, next) {
      final isReject =
          ref.read(provider.notifier).action == CaptureAction.reject;
      if (isReject && next.result != null && previous?.result == null) {
        Navigator.of(context).pop(true);
      }
    });
    final state = ref.watch(provider);
    final isReject = ref.read(provider.notifier).action == CaptureAction.reject;
    return RecordFormDialog(
      title: 'Reject capture',
      note:
          'The capture is closed and its draft is kept for the record. '
          'Nothing is posted.',
      fields: const [captureRejectReason],
      submitLabel: 'Reject capture',
      keyGenerator: ref.read(idempotencyKeyGeneratorProvider),
      isSubmitting: isReject && state.isRunning,
      failure: isReject ? state.failure : null,
      onCancel: () => Navigator.of(context).pop(),
      onSubmit: (submission) => unawaited(
        ref
            .read(provider.notifier)
            .reject(submission.values.get(captureRejectReason)!.trim()),
      ),
    );
  }
}
