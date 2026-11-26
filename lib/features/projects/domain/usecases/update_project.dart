import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/projects_repository.dart';

/// Input for [UpdateProject].
@immutable
final class UpdateProjectParams {
  const UpdateProjectParams({required this.projectId, required this.draft});

  final String projectId;
  final ProjectDraft draft;

  @override
  bool operator ==(Object other) =>
      other is UpdateProjectParams &&
      other.projectId == projectId &&
      other.draft == draft;

  @override
  int get hashCode => Object.hash(projectId, draft);
}

/// `PUT /projects/{projectId}` (Owner, Admin). A closed project answers
/// `PROJECT_CLOSED`.
final class UpdateProject implements UseCase<Project, UpdateProjectParams> {
  const UpdateProject(this._repository);

  final ProjectsRepository _repository;

  @override
  FutureEither<Project> call(UpdateProjectParams params) =>
      _repository.updateProject(
        projectId: params.projectId,
        draft: params.draft,
      );
}
