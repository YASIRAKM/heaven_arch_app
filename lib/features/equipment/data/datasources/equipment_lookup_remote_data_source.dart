import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/network/query_parameters.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/equipment/data/models/equipment_lookup_option_model.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_lookup_option.dart';

/// Reads form choices. Paged lists take the first page at the API maximum of
/// 200 records.
abstract interface class EquipmentLookupRemoteDataSource {
  Future<List<EquipmentLookupOption>> getProjectOptions();

  Future<List<EquipmentLookupOption>> getVehicleOptions();

  Future<List<EquipmentLookupOption>> getVendorOptions();

  Future<List<EquipmentLookupOption>> getCashAccountOptions();
}

final class EquipmentLookupRemoteDataSourceImpl
    implements EquipmentLookupRemoteDataSource {
  const EquipmentLookupRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  Future<List<EquipmentLookupOption>> _firstPage(
    String path,
    EquipmentLookupOption Function(Json json) parse,
  ) async {
    final body = await _client.get<Object>(
      path,
      queryParameters: buildQueryParameters(
        page: const PageRequest(pageSize: PageRequest.maxPageSize),
      ),
    );
    return unwrapPaged(body, parse).items;
  }

  @override
  Future<List<EquipmentLookupOption>> getProjectOptions() =>
      _firstPage('projects', EquipmentLookupOptionModel.project);

  @override
  Future<List<EquipmentLookupOption>> getVehicleOptions() =>
      _firstPage('vehicles', EquipmentLookupOptionModel.vehicle);

  @override
  Future<List<EquipmentLookupOption>> getVendorOptions() =>
      _firstPage('vendors', EquipmentLookupOptionModel.vendor);

  @override
  Future<List<EquipmentLookupOption>> getCashAccountOptions() async {
    final body = await _client.get<Object>('cash-accounts');
    return unwrapData(body, (data) {
      if (data is! List) {
        throw const ServerException('Unexpected response from the server.');
      }
      return [
        for (final item in data)
          if (item is Json && EquipmentLookupOptionModel.isActiveAccount(item))
            EquipmentLookupOptionModel.cashAccount(item),
      ];
    });
  }
}
