import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/data/datasources/projects_remote_data_source.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_access_repository.dart';

final class ProjectAccessRepositoryImpl implements ProjectAccessRepository {
  const ProjectAccessRepositoryImpl(this._remote);

  final ProjectsRemoteDataSource _remote;

  @override
  FutureEither<List<ProjectAssignment>> listAssignments(String projectId) =>
      guard(
        () async => [
          for (final m in await _remote.listAssignments(projectId))
            m.toEntity(),
        ],
      );

  @override
  FutureEither<ProjectAssignment> assignMember({
    required String projectId,
    required String userId,
  }) => guard(() async => (await _remote.assign(projectId, userId)).toEntity());

  @override
  FutureEither<Unit> unassignMember({
    required String projectId,
    required String userId,
  }) => guard(() async {
    await _remote.unassign(projectId, userId);
    return unit;
  });

  @override
  FutureEither<List<BusinessMember>> listMembers() => guard(
    () async => [for (final m in await _remote.listMembers()) m.toEntity()],
  );
}
