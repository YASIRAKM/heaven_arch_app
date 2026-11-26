import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_ledger.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_workspace_repository.dart';

/// Input for [GetProjectLedger]. [from] and [to] are date-only.
@immutable
final class ProjectLedgerParams {
  const ProjectLedgerParams({required this.projectId, this.from, this.to});

  final String projectId;
  final DateTime? from;
  final DateTime? to;

  @override
  bool operator ==(Object other) =>
      other is ProjectLedgerParams &&
      other.projectId == projectId &&
      other.from == from &&
      other.to == to;

  @override
  int get hashCode => Object.hash(projectId, from, to);
}

/// `GET /projects/{projectId}/ledger?from&to`. `from` after `to` answers
/// `VALIDATION_ERROR`.
final class GetProjectLedger
    implements UseCase<ProjectLedger, ProjectLedgerParams> {
  const GetProjectLedger(this._repository);

  final ProjectWorkspaceRepository _repository;

  @override
  FutureEither<ProjectLedger> call(ProjectLedgerParams params) =>
      _repository.getLedger(
        projectId: params.projectId,
        from: params.from,
        to: params.to,
      );
}
