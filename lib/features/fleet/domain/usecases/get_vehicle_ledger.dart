import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_ledger.dart';
import 'package:heavens_architecture/features/fleet/domain/repositories/fleet_repository.dart';

/// Loads entries and totals for a period (`GET /vehicles/{vehicleId}/transactions`).
final class GetVehicleLedger
    implements UseCase<VehicleLedger, VehicleLedgerQuery> {
  const GetVehicleLedger(this._repository);

  final FleetReader _repository;

  @override
  FutureEither<VehicleLedger> call(VehicleLedgerQuery params) =>
      _repository.getVehicleLedger(params);
}
