import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/domain/repositories/clients_repository.dart';

/// Loads one client by id. Not found also means "not visible to you".
final class GetClient implements UseCase<Client, String> {
  const GetClient(this._repository);

  final ClientsRepository _repository;

  @override
  FutureEither<Client> call(String params) => _repository.getClient(params);
}
