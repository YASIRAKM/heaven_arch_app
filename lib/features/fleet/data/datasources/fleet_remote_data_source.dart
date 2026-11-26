import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/network/query_parameters.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/fleet/data/models/fleet_report_model.dart';
import 'package:heavens_architecture/features/fleet/data/models/fleet_request_models.dart';
import 'package:heavens_architecture/features/fleet/data/models/fleet_wire.dart';
import 'package:heavens_architecture/features/fleet/data/models/vehicle_ledger_model.dart';
import 'package:heavens_architecture/features/fleet/data/models/vehicle_model.dart';
import 'package:heavens_architecture/features/fleet/data/models/vehicle_transaction_model.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_report.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_ledger.dart';

/// Calls `/vehicles` and `/reports/vehicles`. Throws `ServerException` or
/// `NetworkException`.
abstract interface class FleetRemoteDataSource {
  Future<Paged<VehicleModel>> getVehicles(VehicleListQuery query);

  Future<VehicleModel> getVehicle(String vehicleId);

  Future<VehicleModel> createVehicle(VehicleDraft draft);

  Future<VehicleModel> updateVehicle(String vehicleId, VehicleDraft draft);

  Future<VehicleLedger> getVehicleLedger(VehicleLedgerQuery query);

  Future<VehicleTransactionModel> recordTransaction(
    RecordVehicleTransactionParams params,
  );

  Future<VehicleTransactionModel> correctTransaction(
    CorrectVehicleTransactionParams params,
  );

  Future<void> voidTransaction(VoidVehicleTransactionParams params);

  Future<FleetReport> getFleetReport(FleetPeriod period);
}

final class FleetRemoteDataSourceImpl implements FleetRemoteDataSource {
  const FleetRemoteDataSourceImpl(this._client);

  static const _vehicles = 'vehicles';

  final ApiClient _client;

  String _vehicle(String id) => '$_vehicles/${Uri.encodeComponent(id)}';

  String _transactions(String vehicleId) =>
      '${_vehicle(vehicleId)}/transactions';

  Map<String, Object?> _range(FleetPeriod period) => {
    'from': period.from,
    'to': period.to,
  };

  @override
  Future<Paged<VehicleModel>> getVehicles(VehicleListQuery query) async {
    final status = query.status;
    final body = await _client.get<Object>(
      _vehicles,
      queryParameters: buildQueryParameters(
        page: query.page,
        filters: {
          'status': status == null ? null : FleetWire.enumToWire(status),
        },
      ),
    );
    return unwrapPaged(body, VehicleModel.fromJson);
  }

  @override
  Future<VehicleModel> getVehicle(String vehicleId) async {
    final body = await _client.get<Object>(_vehicle(vehicleId));
    return unwrapObject(body, VehicleModel.fromJson);
  }

  @override
  Future<VehicleModel> createVehicle(VehicleDraft draft) async {
    final body = await _client.post<Object>(
      _vehicles,
      data: FleetRequestModels.vehicle(draft),
    );
    return unwrapObject(body, VehicleModel.fromJson);
  }

  @override
  Future<VehicleModel> updateVehicle(
    String vehicleId,
    VehicleDraft draft,
  ) async {
    final body = await _client.put<Object>(
      _vehicle(vehicleId),
      data: FleetRequestModels.vehicle(draft),
    );
    return unwrapObject(body, VehicleModel.fromJson);
  }

  @override
  Future<VehicleLedger> getVehicleLedger(VehicleLedgerQuery query) async {
    final body = await _client.get<Object>(
      _transactions(query.vehicleId),
      queryParameters: buildQueryParameters(filters: _range(query.period)),
    );
    return unwrapObject(body, VehicleLedgerModel.fromJson);
  }

  @override
  Future<VehicleTransactionModel> recordTransaction(
    RecordVehicleTransactionParams params,
  ) async {
    final body = await _client.post<Object>(
      _transactions(params.vehicleId),
      data: FleetRequestModels.transaction(params.draft),
      options: ApiRequestOptions(idempotencyKey: params.idempotencyKey),
    );
    return unwrapObject(body, VehicleTransactionModel.fromJson);
  }

  @override
  Future<VehicleTransactionModel> correctTransaction(
    CorrectVehicleTransactionParams params,
  ) async {
    final body = await _client.put<Object>(
      '${_transactions(params.vehicleId)}/'
      '${Uri.encodeComponent(params.transactionId)}',
      data: FleetRequestModels.transaction(params.draft),
    );
    return unwrapObject(body, VehicleTransactionModel.fromJson);
  }

  @override
  Future<void> voidTransaction(VoidVehicleTransactionParams params) async {
    await _client.delete<Object>(
      '${_transactions(params.vehicleId)}/'
      '${Uri.encodeComponent(params.transactionId)}',
      queryParameters: buildQueryParameters(
        filters: {'reason': params.reason},
      ),
    );
  }

  @override
  Future<FleetReport> getFleetReport(FleetPeriod period) async {
    final body = await _client.get<Object>(
      'reports/vehicles',
      queryParameters: buildQueryParameters(filters: _range(period)),
    );
    return unwrapObject(body, FleetReportModel.fromJson);
  }
}
