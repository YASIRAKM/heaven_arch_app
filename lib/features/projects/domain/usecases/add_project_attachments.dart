import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_attachment_upload.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_attachments_repository.dart';

/// `POST /projects/{projectId}/attachments`: files one or more plan images
/// or PDFs under a category.
///
/// Mirrors the two simple server checks for fast feedback (at least one
/// file, `AttachmentService.StoreManyAsync`; title at most 200 characters,
/// the `Title` column). File type, size and count limits are server
/// configuration, so the server's answer decides them.
final class AddProjectAttachments
    implements UseCase<List<ProjectAttachment>, ProjectAttachmentUpload> {
  const AddProjectAttachments(this._repository);

  final ProjectAttachmentsRepository _repository;

  @override
  FutureEither<List<ProjectAttachment>> call(
    ProjectAttachmentUpload params,
  ) async {
    if (params.files.isEmpty) {
      return const Left(
        Failure.validation(
          message: 'Choose at least one file.',
          fields: {
            'files': ['At least one file is required.'],
          },
        ),
      );
    }
    final title = params.title?.trim() ?? '';
    if (title.length > ProjectAttachmentUpload.titleMaxLength) {
      return const Left(
        Failure.validation(
          message: 'The title is too long.',
          fields: {
            'title': [
              'Use at most ${ProjectAttachmentUpload.titleMaxLength} characters.',
            ],
          },
        ),
      );
    }
    return _repository.addAttachments(
      ProjectAttachmentUpload(
        projectId: params.projectId,
        type: params.type,
        files: params.files,
        title: title.isEmpty ? null : title,
      ),
    );
  }
}
