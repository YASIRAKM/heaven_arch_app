import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client_input.dart';
import 'package:heavens_architecture/features/clients/domain/repositories/clients_repository.dart';

/// Edits a client (Owner, Administrator). The server refuses an archived
/// client with `INVALID_STATE`.
final class UpdateClient implements UseCase<Client, UpdateClientParams> {
  const UpdateClient(this._repository);

  final ClientsRepository _repository;

  @override
  FutureEither<Client> call(UpdateClientParams params) =>
      _repository.updateClient(params.clientId, params.input);
}

final class UpdateClientParams {
  const UpdateClientParams({required this.clientId, required this.input});

  final String clientId;
  final ClientInput input;
}
