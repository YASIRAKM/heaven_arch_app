import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/domain/repositories/advances_repositories.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/party_search_params.dart';

/// `GET /projects?search&page`: projects a receipt can be recorded against.
final class SearchAdvanceProjects
    implements UseCase<Paged<AdvanceProject>, PartySearchParams> {
  const SearchAdvanceProjects(this._repository);

  final ClientAdvancesRepository _repository;

  @override
  FutureEither<Paged<AdvanceProject>> call(PartySearchParams params) =>
      _repository.searchProjects(
        search: params.search,
        page: params.page,
      );
}
