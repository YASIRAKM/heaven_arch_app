import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/fleet/data/datasources/fleet_remote_data_source.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_report.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_ledger.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_transaction.dart';
import 'package:heavens_architecture/features/fleet/domain/repositories/fleet_repository.dart';

final class FleetRepositoryImpl implements FleetRepository {
  const FleetRepositoryImpl(this._remote);

  final FleetRemoteDataSource _remote;

  @override
  FutureEither<Paged<Vehicle>> getVehicles(VehicleListQuery query) => guard(
    () async => (await _remote.getVehicles(query)).map((m) => m.toEntity()),
  );

  @override
  FutureEither<Vehicle> getVehicle(String vehicleId) =>
      guard(() async => (await _remote.getVehicle(vehicleId)).toEntity());

  @override
  FutureEither<Vehicle> createVehicle(VehicleDraft draft) =>
      guard(() async => (await _remote.createVehicle(draft)).toEntity());

  @override
  FutureEither<Vehicle> updateVehicle(UpdateVehicleParams params) => guard(
    () async => (await _remote.updateVehicle(
      params.vehicleId,
      params.draft,
    )).toEntity(),
  );

  @override
  FutureEither<VehicleLedger> getVehicleLedger(VehicleLedgerQuery query) =>
      guard(() => _remote.getVehicleLedger(query));

  @override
  FutureEither<VehicleTransaction> recordTransaction(
    RecordVehicleTransactionParams params,
  ) => guard(() async => (await _remote.recordTransaction(params)).toEntity());

  @override
  FutureEither<VehicleTransaction> correctTransaction(
    CorrectVehicleTransactionParams params,
  ) => guard(() async => (await _remote.correctTransaction(params)).toEntity());

  @override
  FutureEither<void> voidTransaction(VoidVehicleTransactionParams params) =>
      guard(() => _remote.voidTransaction(params));

  @override
  FutureEither<FleetReport> getFleetReport(FleetPeriod period) =>
      guard(() => _remote.getFleetReport(period));
}
