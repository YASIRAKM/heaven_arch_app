import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/presentation/materials_permissions.dart';
import 'package:heavens_architecture/features/materials/presentation/pages/bill_editor_host.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/file_capture_controller.dart';
import 'package:heavens_architecture/features/materials/presentation/widgets/editor_pending_dialog.dart';
import 'package:heavens_architecture/features/materials/presentation/widgets/file_capture_dialog.dart';

/// Opens the photo or PDF capture form and pops with the created capture
/// once the server confirms the upload.
class FileCaptureHost extends ConsumerWidget {
  const FileCaptureHost({
    required this.kind,
    this.initialProjectId,
    super.key,
  });

  final FileCaptureKind kind;
  final String? initialProjectId;

  String get _title => switch (kind) {
    FileCaptureKind.photos => 'Bill photos',
    FileCaptureKind.pdf => 'Bill PDF',
  };

  String get _chooseLabel => switch (kind) {
    FileCaptureKind.photos => 'Choose photos',
    FileCaptureKind.pdf => 'Choose PDFs',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = fileCaptureControllerProvider(kind);
    ref.listen(provider, (previous, next) {
      final created = next.upload.result;
      if (created != null && previous?.upload.result == null) {
        Navigator.of(context).pop<Capture>(created);
      }
    });
    void close() => Navigator.of(context).pop();
    final lookups = BillLookups.watch(ref);
    if (lookups.isLoading) {
      return EditorPendingDialog(
        title: _title,
        message: 'Loading choices',
        onClose: close,
      );
    }
    final state = ref.watch(provider);
    final controller = ref.read(provider.notifier);
    return FileCaptureDialog(
      title: _title,
      chooseLabel: _chooseLabel,
      files: [
        for (final file in state.files)
          ChosenFile(name: file.fileName, sizeBytes: file.bytes.length),
      ],
      vendors: lookups.vendors,
      projects: lookups.projects,
      initialProjectId: initialProjectId,
      requireProject: MaterialsPermissions(
        ref.watch(currentUserRoleProvider),
      ).mustLinkProject,
      isSubmitting: state.upload.isRunning,
      failure: state.upload.failure,
      pickFailure: state.pickFailure,
      onTakePhoto: kind == FileCaptureKind.photos
          ? () => unawaited(controller.captureFromCamera())
          : null,
      onChoose: () => unawaited(controller.pick()),
      onRemove: controller.remove,
      onCancel: close,
      onSubmit: (values) => unawaited(
        controller.submit(
          projectId: values.projectId,
          vendorId: values.vendorId,
        ),
      ),
    );
  }
}
