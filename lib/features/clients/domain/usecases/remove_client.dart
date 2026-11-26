import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client_removal.dart';
import 'package:heavens_architecture/features/clients/domain/repositories/clients_repository.dart';

/// Archives a client with project history, or deletes one without
/// (Owner, Administrator). The result says which happened.
final class RemoveClient implements UseCase<ClientRemoval, String> {
  const RemoveClient(this._repository);

  final ClientsRepository _repository;

  @override
  FutureEither<ClientRemoval> call(String params) =>
      _repository.removeClient(params);
}
