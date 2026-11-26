import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_upload_file.dart';

/// `ProjectAttachmentForm`: one or more images or PDFs filed under one plan
/// category. The server stores one attachment per file; a blank [title]
/// makes it use each file's own name.
final class ProjectAttachmentUpload {
  const ProjectAttachmentUpload({
    required this.projectId,
    required this.type,
    required this.files,
    this.title,
  });

  /// `ProjectAttachment.Title` column length.
  static const titleMaxLength = 200;

  final String projectId;
  final ProjectAttachmentType type;
  final List<ProjectUploadFile> files;
  final String? title;
}
