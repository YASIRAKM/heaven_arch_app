import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_records.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_workspace_repository.dart';

/// `GET /projects/{projectId}/quotations`. Takes the project id.
final class ListProjectQuotations
    implements UseCase<List<ProjectQuotation>, String> {
  const ListProjectQuotations(this._repository);

  final ProjectWorkspaceRepository _repository;

  @override
  FutureEither<List<ProjectQuotation>> call(String params) =>
      _repository.listQuotations(params);
}
