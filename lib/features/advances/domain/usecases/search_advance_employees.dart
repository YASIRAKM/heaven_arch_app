import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/domain/repositories/advances_repositories.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/party_search_params.dart';

/// `GET /employees?search&page`: active and inactive employees, so the open
/// advances of an inactive employee can still be viewed and cancelled
/// (Owner, Admin, Supervisor may list; paying is Owner, Admin and only to an
/// active employee).
final class SearchAdvanceEmployees
    implements UseCase<Paged<AdvanceEmployee>, PartySearchParams> {
  const SearchAdvanceEmployees(this._repository);

  final EmployeeAdvancesRepository _repository;

  @override
  FutureEither<Paged<AdvanceEmployee>> call(PartySearchParams params) =>
      _repository.searchEmployees(
        search: params.search,
        page: params.page,
      );
}
