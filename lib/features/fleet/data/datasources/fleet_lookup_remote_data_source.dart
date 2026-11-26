import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/network/query_parameters.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/fleet/data/models/fleet_lookup_option_model.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_lookup_option.dart';

/// Reads form choices: the first page of projects (up to the API maximum of
/// 200) and every cash account.
abstract interface class FleetLookupRemoteDataSource {
  Future<List<FleetLookupOption>> getProjectOptions();

  Future<List<FleetLookupOption>> getCashAccountOptions();
}

final class FleetLookupRemoteDataSourceImpl
    implements FleetLookupRemoteDataSource {
  const FleetLookupRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  @override
  Future<List<FleetLookupOption>> getProjectOptions() async {
    final body = await _client.get<Object>(
      'projects',
      queryParameters: buildQueryParameters(
        page: const PageRequest(pageSize: PageRequest.maxPageSize),
      ),
    );
    return unwrapPaged(body, FleetLookupOptionModel.project).items;
  }

  @override
  Future<List<FleetLookupOption>> getCashAccountOptions() async {
    final body = await _client.get<Object>('cash-accounts');
    return unwrapData(body, (data) {
      if (data is! List) {
        throw const ServerException('Unexpected response from the server.');
      }
      return [
        for (final item in data)
          if (item is Json && FleetLookupOptionModel.isActiveAccount(item))
            FleetLookupOptionModel.cashAccount(item),
      ];
    });
  }
}
