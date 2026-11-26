import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle.dart';
import 'package:heavens_architecture/features/fleet/domain/fleet_rules.dart';
import 'package:heavens_architecture/features/fleet/domain/repositories/fleet_repository.dart';

/// Updates a vehicle (`PUT /vehicles/{vehicleId}`).
///
/// Mirrors the server's field rules first, so an invalid draft never reaches
/// the API; the server's answer still decides.
final class UpdateVehicle implements UseCase<Vehicle, UpdateVehicleParams> {
  const UpdateVehicle(this._repository);

  final FleetWriter _repository;

  @override
  FutureEither<Vehicle> call(UpdateVehicleParams params) async {
    final invalid = FleetRules.checkVehicle(params.draft);
    if (invalid != null) return Left(invalid);
    return _repository.updateVehicle(params);
  }
}
