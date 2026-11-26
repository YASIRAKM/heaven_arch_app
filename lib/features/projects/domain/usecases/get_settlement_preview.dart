import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_records.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_workspace_repository.dart';

/// `GET /projects/{projectId}/settlement-preview` (Owner, Admin). Takes the
/// project id. Nothing is saved.
final class GetSettlementPreview implements UseCase<ProjectSettlement, String> {
  const GetSettlementPreview(this._repository);

  final ProjectWorkspaceRepository _repository;

  @override
  FutureEither<ProjectSettlement> call(String params) =>
      _repository.getSettlementPreview(params);
}
