import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/projects_repository.dart';

/// `GET /projects`. Site Supervisors and Viewers get assigned projects only.
final class ListProjects implements UseCase<Paged<Project>, ProjectListQuery> {
  const ListProjects(this._repository);

  final ProjectsRepository _repository;

  @override
  FutureEither<Paged<Project>> call(ProjectListQuery params) =>
      _repository.listProjects(params);
}
