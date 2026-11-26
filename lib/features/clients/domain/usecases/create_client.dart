import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client_input.dart';
import 'package:heavens_architecture/features/clients/domain/repositories/clients_repository.dart';

/// Creates a client (Owner, Administrator). Posts nothing to any ledger.
final class CreateClient implements UseCase<Client, ClientInput> {
  const CreateClient(this._repository);

  final ClientsRepository _repository;

  @override
  FutureEither<Client> call(ClientInput params) =>
      _repository.createClient(params);
}
