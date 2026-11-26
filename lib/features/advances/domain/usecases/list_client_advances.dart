import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/advances/domain/entities/client_advance.dart';
import 'package:heavens_architecture/features/advances/domain/repositories/advances_repositories.dart';

/// `GET /projects/{projectId}/advances` (any member, assigned projects
/// only for Site Supervisors and Viewers). Takes the project id.
final class ListClientAdvances implements UseCase<List<ClientAdvance>, String> {
  const ListClientAdvances(this._repository);

  final ClientAdvancesRepository _repository;

  @override
  FutureEither<List<ClientAdvance>> call(String params) =>
      _repository.listClientAdvances(params);
}
