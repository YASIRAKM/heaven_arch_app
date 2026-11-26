import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/clients/data/datasources/clients_remote_data_source.dart';
import 'package:heavens_architecture/features/clients/data/models/client_request_model.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client_input.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client_removal.dart';
import 'package:heavens_architecture/features/clients/domain/entities/clients_query.dart';
import 'package:heavens_architecture/features/clients/domain/repositories/clients_repository.dart';

final class ClientsRepositoryImpl implements ClientsRepository {
  const ClientsRepositoryImpl({required ClientsRemoteDataSource remote})
    : _remote = remote;

  final ClientsRemoteDataSource _remote;

  @override
  FutureEither<Paged<Client>> getClients(ClientsQuery query) => guard(
    () async => (await _remote.getClients(query)).map((m) => m.toEntity()),
  );

  @override
  FutureEither<Client> getClient(String clientId) =>
      guard(() async => (await _remote.getClient(clientId)).toEntity());

  @override
  FutureEither<Client> createClient(ClientInput input) => guard(
    () async => (await _remote.createClient(
      ClientRequestModel.fromInput(input),
    )).toEntity(),
  );

  @override
  FutureEither<Client> updateClient(String clientId, ClientInput input) =>
      guard(
        () async => (await _remote.updateClient(
          clientId,
          ClientRequestModel.fromInput(input),
        )).toEntity(),
      );

  @override
  FutureEither<ClientRemoval> removeClient(String clientId) =>
      guard(() async => (await _remote.removeClient(clientId)).toEntity());
}
