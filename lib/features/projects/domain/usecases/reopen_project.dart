import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/projects_repository.dart';

/// Input for [ReopenProject].
@immutable
final class ReopenProjectParams {
  const ReopenProjectParams({required this.projectId, required this.reason});

  final String projectId;
  final String reason;

  @override
  bool operator ==(Object other) =>
      other is ReopenProjectParams &&
      other.projectId == projectId &&
      other.reason == reason;

  @override
  int get hashCode => Object.hash(projectId, reason);
}

/// `POST /projects/{projectId}/reopen` (Owner). Only a closed project can be
/// reopened (`INVALID_STATE` otherwise); the reason is audited.
final class ReopenProject implements UseCase<Project, ReopenProjectParams> {
  const ReopenProject(this._repository);

  final ProjectsRepository _repository;

  @override
  FutureEither<Project> call(ReopenProjectParams params) =>
      _repository.reopenProject(
        projectId: params.projectId,
        reason: params.reason,
      );
}
