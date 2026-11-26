import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/domain/entities/clients_query.dart';
import 'package:heavens_architecture/features/clients/domain/repositories/clients_repository.dart';

/// Lists clients visible to the member, one page at a time.
final class GetClients implements UseCase<Paged<Client>, ClientsQuery> {
  const GetClients(this._repository);

  final ClientsRepository _repository;

  @override
  FutureEither<Paged<Client>> call(ClientsQuery params) =>
      _repository.getClients(params);
}
