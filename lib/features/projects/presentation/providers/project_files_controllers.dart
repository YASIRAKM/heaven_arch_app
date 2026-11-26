import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_attachment_upload.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_statement_export.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_statement_export_request.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/projects_providers.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/projects_queries.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'project_files_controllers.g.dart';

// Plan uploads and the ledger statement export. Each reports idle (data
// null), in flight (loading), success (data with the server's answer) and
// failure (error is the Failure). Neither changes a balance, so neither
// bumps `LedgerRevision`.

/// Whether a failed plan upload may still have been stored by the server.
///
/// `POST /projects/{id}/attachments` has no `[Idempotent]` filter, so a
/// resubmit after a lost response stores every file again. A timeout, a
/// dropped connection or a cancel can happen after the server committed;
/// only a rejected certificate proves the request never reached it.
bool isPlanUploadOutcomeUnknown(Failure failure) => switch (failure) {
  NetworkFailure(:final kind) => kind != NetworkErrorKind.badCertificate,
  _ => false,
};

/// Uploads plan files to a project. Success holds the attachments created.
/// When the outcome is unknown ([isPlanUploadOutcomeUnknown]) the plan list
/// is re-read too, so the user can see whether the files arrived.
@riverpod
class AddProjectAttachmentsController
    extends _$AddProjectAttachmentsController {
  @override
  AsyncValue<List<ProjectAttachment>?> build() => const AsyncData(null);

  Future<void> upload(ProjectAttachmentUpload upload) async {
    state = const AsyncLoading();
    final result = await ref.read(addProjectAttachmentsProvider).call(upload);
    if (!ref.mounted) return;
    result.fold(
      (failure) {
        if (isPlanUploadOutcomeUnknown(failure)) _refresh(upload.projectId);
        state = AsyncError(failure, StackTrace.current);
      },
      (created) {
        _refresh(upload.projectId);
        state = AsyncData(created);
      },
    );
  }

  void _refresh(String projectId) => ref
    ..invalidate(projectAttachmentsProvider(projectId))
    ..invalidate(projectDetailProvider(projectId));

  void reset() => state = const AsyncData(null);
}

/// Asks the server for a project statement file. Success holds the export
/// job, which may itself report `failed` with the server's reason.
@riverpod
class ProjectStatementExportController
    extends _$ProjectStatementExportController {
  @override
  AsyncValue<ProjectStatementExport?> build() => const AsyncData(null);

  Future<void> export(ProjectStatementExportRequest request) async {
    state = const AsyncLoading();
    final result = await ref.read(exportProjectStatementProvider).call(request);
    if (!ref.mounted) return;
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      AsyncData.new,
    );
  }

  void reset() => state = const AsyncData(null);
}
