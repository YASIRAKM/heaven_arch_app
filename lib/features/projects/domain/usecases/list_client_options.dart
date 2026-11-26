import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/projects_repository.dart';

/// `GET /clients`: clients a new project can belong to. Takes an optional
/// search text.
final class ListClientOptions implements UseCase<Paged<ClientOption>, String?> {
  const ListClientOptions(this._repository);

  final ProjectsRepository _repository;

  @override
  FutureEither<Paged<ClientOption>> call(String? params) =>
      _repository.listClientOptions(search: params);
}
