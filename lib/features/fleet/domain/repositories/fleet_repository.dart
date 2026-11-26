import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_report.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_ledger.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_transaction.dart';

/// Reads the vehicle register, entries and period totals (`/vehicles`,
/// `/reports/vehicles`). Owner and Administrator only on the server.
abstract interface class FleetReader {
  FutureEither<Paged<Vehicle>> getVehicles(VehicleListQuery query);

  FutureEither<Vehicle> getVehicle(String vehicleId);

  FutureEither<VehicleLedger> getVehicleLedger(VehicleLedgerQuery query);

  FutureEither<FleetReport> getFleetReport(FleetPeriod period);
}

/// Writes vehicles and their entries. Every entry write posts to the
/// cashbook (and the project ledger for allocated expenses) on the server.
abstract interface class FleetWriter {
  FutureEither<Vehicle> createVehicle(VehicleDraft draft);

  FutureEither<Vehicle> updateVehicle(UpdateVehicleParams params);

  FutureEither<VehicleTransaction> recordTransaction(
    RecordVehicleTransactionParams params,
  );

  FutureEither<VehicleTransaction> correctTransaction(
    CorrectVehicleTransactionParams params,
  );

  FutureEither<void> voidTransaction(VoidVehicleTransactionParams params);
}

/// The fleet feature's full repository.
abstract interface class FleetRepository implements FleetReader, FleetWriter {}
