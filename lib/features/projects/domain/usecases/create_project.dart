import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/projects_repository.dart';

/// Input for [CreateProject].
@immutable
final class CreateProjectParams {
  const CreateProjectParams({required this.clientId, required this.draft});

  final String clientId;
  final ProjectDraft draft;

  @override
  bool operator ==(Object other) =>
      other is CreateProjectParams &&
      other.clientId == clientId &&
      other.draft == draft;

  @override
  int get hashCode => Object.hash(clientId, draft);
}

/// `POST /clients/{clientId}/projects` (Owner, Admin). An archived client
/// answers `INVALID_STATE`.
final class CreateProject implements UseCase<Project, CreateProjectParams> {
  const CreateProject(this._repository);

  final ProjectsRepository _repository;

  @override
  FutureEither<Project> call(CreateProjectParams params) =>
      _repository.createProject(
        clientId: params.clientId,
        draft: params.draft,
      );
}
