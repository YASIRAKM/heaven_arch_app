import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/domain/repositories/advances_repositories.dart';

/// `GET /projects/{projectId}`: the project and its server balance. Takes
/// the project id.
final class GetAdvanceProjectSummary
    implements UseCase<AdvanceProjectSummary, String> {
  const GetAdvanceProjectSummary(this._repository);

  final ClientAdvancesRepository _repository;

  @override
  FutureEither<AdvanceProjectSummary> call(String params) =>
      _repository.getProjectSummary(params);
}
