import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_records.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_workspace_repository.dart';

/// `GET /projects/{projectId}/settlements` (Owner, Admin). Takes the
/// project id.
final class ListProjectSettlements
    implements UseCase<List<ProjectSettlement>, String> {
  const ListProjectSettlements(this._repository);

  final ProjectWorkspaceRepository _repository;

  @override
  FutureEither<List<ProjectSettlement>> call(String params) =>
      _repository.listSettlements(params);
}
