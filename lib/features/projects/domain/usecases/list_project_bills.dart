import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_records.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_workspace_repository.dart';

/// Input for [ListProjectBills].
@immutable
final class ProjectBillsParams {
  const ProjectBillsParams({required this.projectId, this.page = 1});

  final String projectId;
  final int page;

  @override
  bool operator ==(Object other) =>
      other is ProjectBillsParams &&
      other.projectId == projectId &&
      other.page == page;

  @override
  int get hashCode => Object.hash(projectId, page);
}

/// `GET /material-bills?projectId=`.
final class ListProjectBills
    implements UseCase<Paged<ProjectBill>, ProjectBillsParams> {
  const ListProjectBills(this._repository);

  final ProjectWorkspaceRepository _repository;

  @override
  FutureEither<Paged<ProjectBill>> call(ProjectBillsParams params) =>
      _repository.listBills(
        projectId: params.projectId,
        page: params.page,
      );
}
