import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_access_repository.dart';

/// `GET /projects/{projectId}/assignments`. Takes the project id.
final class ListProjectAssignments
    implements UseCase<List<ProjectAssignment>, String> {
  const ListProjectAssignments(this._repository);

  final ProjectAccessRepository _repository;

  @override
  FutureEither<List<ProjectAssignment>> call(String params) =>
      _repository.listAssignments(params);
}
