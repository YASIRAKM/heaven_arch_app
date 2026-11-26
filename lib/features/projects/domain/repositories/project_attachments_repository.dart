import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_attachment_upload.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';

/// A project's plan files (3D, ground floor, first floor, other).
abstract interface class ProjectAttachmentsRepository {
  /// `GET /projects/{projectId}/attachments`, ordered by category then
  /// upload time. Each file carries a fresh short-lived signed link.
  FutureEither<List<ProjectAttachment>> listAttachments(String projectId);

  /// `POST /projects/{projectId}/attachments` (Owner, Administrator, Site
  /// Supervisor). Returns the attachments created, one per file.
  FutureEither<List<ProjectAttachment>> addAttachments(
    ProjectAttachmentUpload upload,
  );
}
