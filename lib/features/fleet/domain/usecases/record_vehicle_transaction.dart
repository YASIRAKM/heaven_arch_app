import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_transaction.dart';
import 'package:heavens_architecture/features/fleet/domain/fleet_rules.dart';
import 'package:heavens_architecture/features/fleet/domain/repositories/fleet_repository.dart';

/// Records income or a cost (`POST /vehicles/{vehicleId}/transactions`, idempotent).
///
/// Mirrors the server's field rules first, so an invalid draft never reaches
/// the API; the server's answer still decides.
final class RecordVehicleTransaction
    implements UseCase<VehicleTransaction, RecordVehicleTransactionParams> {
  const RecordVehicleTransaction(this._repository);

  final FleetWriter _repository;

  @override
  FutureEither<VehicleTransaction> call(
    RecordVehicleTransactionParams params,
  ) async {
    final invalid = FleetRules.checkTransaction(params.draft);
    if (invalid != null) return Left(invalid);
    return _repository.recordTransaction(params);
  }
}
