import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_ledger.dart';
import 'package:heavens_architecture/features/fleet/presentation/providers/async_result.dart';
import 'package:heavens_architecture/features/fleet/presentation/providers/fleet_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'vehicle_detail_controllers.g.dart';

/// One vehicle, by the `:vehicleId` path parameter.
@Riverpod(retry: noAutoRetry)
class VehicleDetailController extends _$VehicleDetailController {
  @override
  Future<Vehicle> build(String vehicleId) async {
    ref.watch(ledgerRevisionProvider);
    final result = await ref.watch(getVehicleProvider).call(vehicleId);
    return fleetResult(result);
  }
}

/// A vehicle's entries and totals for a period.
@Riverpod(retry: noAutoRetry)
class VehicleLedgerController extends _$VehicleLedgerController {
  @override
  Future<VehicleLedger> build(VehicleLedgerQuery query) async {
    ref.watch(ledgerRevisionProvider);
    final result = await ref.watch(getVehicleLedgerProvider).call(query);
    return fleetResult(result);
  }
}
