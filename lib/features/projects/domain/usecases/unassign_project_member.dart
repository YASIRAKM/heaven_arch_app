import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_access_repository.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/project_member_params.dart';

/// `DELETE /projects/{projectId}/assignments/{userId}` (Owner, Admin).
final class UnassignProjectMember
    implements UseCase<Unit, ProjectMemberParams> {
  const UnassignProjectMember(this._repository);

  final ProjectAccessRepository _repository;

  @override
  FutureEither<Unit> call(ProjectMemberParams params) =>
      _repository.unassignMember(
        projectId: params.projectId,
        userId: params.userId,
      );
}
