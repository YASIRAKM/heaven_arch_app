import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/network/query_parameters.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/clients/data/models/client_model.dart';
import 'package:heavens_architecture/features/clients/data/models/client_removal_model.dart';
import 'package:heavens_architecture/features/clients/data/models/client_request_model.dart';
import 'package:heavens_architecture/features/clients/domain/entities/clients_query.dart';

/// Calls `/clients` on the WorkLedger API. Throws `ServerException` or
/// `NetworkException` (from [ApiClient]) and `ServerException` for a
/// malformed envelope.
abstract interface class ClientsRemoteDataSource {
  Future<Paged<ClientModel>> getClients(ClientsQuery query);

  Future<ClientModel> getClient(String clientId);

  Future<ClientModel> createClient(ClientRequestModel request);

  Future<ClientModel> updateClient(String clientId, ClientRequestModel request);

  Future<ClientRemovalModel> removeClient(String clientId);
}

final class ClientsRemoteDataSourceImpl implements ClientsRemoteDataSource {
  const ClientsRemoteDataSourceImpl(this._api);

  final ApiClient _api;

  // Relative to the `/api/v1/` base URL, so no leading slash.
  static const _clients = 'clients';

  static String _client(String id) => '$_clients/${Uri.encodeComponent(id)}';

  @override
  Future<Paged<ClientModel>> getClients(ClientsQuery query) async {
    final body = await _api.get<Object?>(
      _clients,
      queryParameters: buildQueryParameters(
        page: query.page,
        filters: {'includeArchived': query.includeArchived ? true : null},
      ),
    );
    return unwrapPaged(body, ClientModel.fromJson);
  }

  @override
  Future<ClientModel> getClient(String clientId) async {
    final body = await _api.get<Object?>(_client(clientId));
    return unwrapObject(body, ClientModel.fromJson);
  }

  @override
  Future<ClientModel> createClient(ClientRequestModel request) async {
    final body = await _api.post<Object?>(_clients, data: request.toJson());
    return unwrapObject(body, ClientModel.fromJson);
  }

  @override
  Future<ClientModel> updateClient(
    String clientId,
    ClientRequestModel request,
  ) async {
    final body = await _api.put<Object?>(
      _client(clientId),
      data: request.toJson(),
    );
    return unwrapObject(body, ClientModel.fromJson);
  }

  @override
  Future<ClientRemovalModel> removeClient(String clientId) async {
    final body = await _api.delete<Object?>(_client(clientId));
    return unwrapObject(body, ClientRemovalModel.fromJson);
  }
}
