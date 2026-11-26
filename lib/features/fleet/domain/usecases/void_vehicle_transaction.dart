import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/domain/repositories/fleet_repository.dart';

/// Voids an entry; the server reverses its postings (`DELETE /vehicles/{vehicleId}/transactions/{transactionId}`).
final class VoidVehicleTransaction
    implements UseCase<void, VoidVehicleTransactionParams> {
  const VoidVehicleTransaction(this._repository);

  final FleetWriter _repository;

  @override
  FutureEither<void> call(VoidVehicleTransactionParams params) =>
      _repository.voidTransaction(params);
}
