import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/projects_repository.dart';

/// `GET /projects/{projectId}`. Takes the project id.
final class GetProject implements UseCase<ProjectDetail, String> {
  const GetProject(this._repository);

  final ProjectsRepository _repository;

  @override
  FutureEither<ProjectDetail> call(String params) =>
      _repository.getProject(params);
}
