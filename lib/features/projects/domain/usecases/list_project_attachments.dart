import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_attachments_repository.dart';

/// `GET /projects/{projectId}/attachments`. Takes the project id.
final class ListProjectAttachments
    implements UseCase<List<ProjectAttachment>, String> {
  const ListProjectAttachments(this._repository);

  final ProjectAttachmentsRepository _repository;

  @override
  FutureEither<List<ProjectAttachment>> call(String params) =>
      _repository.listAttachments(params);
}
