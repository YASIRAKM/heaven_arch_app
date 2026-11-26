import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/data/datasources/projects_remote_data_source.dart';
import 'package:heavens_architecture/features/projects/data/models/project_request_model.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/projects_repository.dart';

final class ProjectsRepositoryImpl implements ProjectsRepository {
  const ProjectsRepositoryImpl(this._remote);

  final ProjectsRemoteDataSource _remote;

  @override
  FutureEither<Paged<Project>> listProjects(ProjectListQuery query) => guard(
    () async => (await _remote.listProjects(query)).map((m) => m.toEntity()),
  );

  @override
  FutureEither<ProjectDetail> getProject(String projectId) =>
      guard(() async => (await _remote.getProject(projectId)).toEntity());

  @override
  FutureEither<Project> createProject({
    required String clientId,
    required ProjectDraft draft,
  }) => guard(
    () async => (await _remote.createProject(
      clientId,
      ProjectRequestModel(draft),
    )).toEntity(),
  );

  @override
  FutureEither<Project> updateProject({
    required String projectId,
    required ProjectDraft draft,
  }) => guard(
    () async => (await _remote.updateProject(
      projectId,
      ProjectRequestModel(draft),
    )).toEntity(),
  );

  @override
  FutureEither<Project> reopenProject({
    required String projectId,
    required String reason,
  }) => guard(
    () async => (await _remote.reopenProject(projectId, reason)).toEntity(),
  );

  @override
  FutureEither<Paged<ClientOption>> listClientOptions({String? search}) =>
      guard(
        () async => (await _remote.listClients(
          search: search,
        )).map((m) => m.toEntity()),
      );
}
