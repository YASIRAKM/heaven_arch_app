import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/data/datasources/projects_remote_data_source.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_attachment_upload.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_attachments_repository.dart';

final class ProjectAttachmentsRepositoryImpl
    implements ProjectAttachmentsRepository {
  const ProjectAttachmentsRepositoryImpl(this._remote);

  final ProjectsRemoteDataSource _remote;

  @override
  FutureEither<List<ProjectAttachment>> listAttachments(String projectId) =>
      guard(
        () async => [
          for (final m in await _remote.listAttachments(projectId))
            m.toEntity(),
        ],
      );

  @override
  FutureEither<List<ProjectAttachment>> addAttachments(
    ProjectAttachmentUpload upload,
  ) => guard(
    () async => [
      for (final m in await _remote.addAttachments(upload)) m.toEntity(),
    ],
  );
}
