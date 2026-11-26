import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_transaction.dart';
import 'package:heavens_architecture/features/fleet/domain/fleet_rules.dart';
import 'package:heavens_architecture/features/fleet/domain/repositories/fleet_repository.dart';

/// Corrects an entry by reversal and re-posting (`PUT /vehicles/{vehicleId}/transactions/{transactionId}`).
///
/// Mirrors the server's field rules first, so an invalid draft never reaches
/// the API; the server's answer still decides.
final class CorrectVehicleTransaction
    implements UseCase<VehicleTransaction, CorrectVehicleTransactionParams> {
  const CorrectVehicleTransaction(this._repository);

  final FleetWriter _repository;

  @override
  FutureEither<VehicleTransaction> call(
    CorrectVehicleTransactionParams params,
  ) async {
    final invalid = FleetRules.checkTransaction(params.draft);
    if (invalid != null) return Left(invalid);
    return _repository.correctTransaction(params);
  }
}
