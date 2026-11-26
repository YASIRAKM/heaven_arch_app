import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/presentation/materials_permissions.dart';
import 'package:heavens_architecture/features/materials/presentation/pages/bill_editor_host.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/voice_capture_controller.dart';
import 'package:heavens_architecture/features/materials/presentation/widgets/editor_pending_dialog.dart';
import 'package:heavens_architecture/features/materials/presentation/widgets/voice_capture_dialog.dart';

/// Opens the voice transcript form and pops with the created capture once
/// the server confirms it.
class VoiceCaptureHost extends ConsumerWidget {
  const VoiceCaptureHost({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(voiceCaptureControllerProvider, (previous, next) {
      final created = next.result;
      if (created != null && previous?.result == null) {
        Navigator.of(context).pop<Capture>(created);
      }
    });
    void close() => Navigator.of(context).pop();
    final lookups = BillLookups.watch(ref);
    if (lookups.isLoading) {
      return EditorPendingDialog(
        title: 'Voice transcript',
        message: 'Loading choices',
        onClose: close,
      );
    }
    final state = ref.watch(voiceCaptureControllerProvider);
    return VoiceCaptureDialog(
      vendors: lookups.vendors,
      projects: lookups.projects,
      requireProject: MaterialsPermissions(
        ref.watch(currentUserRoleProvider),
      ).mustLinkProject,
      isSubmitting: state.isRunning,
      failure: state.failure,
      onCancel: close,
      onSubmit: (values) => unawaited(
        ref
            .read(voiceCaptureControllerProvider.notifier)
            .submit(
              transcript: values.transcript,
              projectId: values.projectId,
              vendorId: values.vendorId,
            ),
      ),
    );
  }
}
