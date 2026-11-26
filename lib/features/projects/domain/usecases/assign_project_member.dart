import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_access_repository.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/project_member_params.dart';

/// `POST /projects/{projectId}/assignments` (Owner, Admin). A repeat
/// assignment answers `DUPLICATE_RECORD`.
final class AssignProjectMember
    implements UseCase<ProjectAssignment, ProjectMemberParams> {
  const AssignProjectMember(this._repository);

  final ProjectAccessRepository _repository;

  @override
  FutureEither<ProjectAssignment> call(ProjectMemberParams params) =>
      _repository.assignMember(
        projectId: params.projectId,
        userId: params.userId,
      );
}
