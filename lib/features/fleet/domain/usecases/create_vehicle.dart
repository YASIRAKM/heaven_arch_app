import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle.dart';
import 'package:heavens_architecture/features/fleet/domain/fleet_rules.dart';
import 'package:heavens_architecture/features/fleet/domain/repositories/fleet_repository.dart';

/// Adds a vehicle (`POST /vehicles`).
///
/// Mirrors the server's field rules first, so an invalid draft never reaches
/// the API; the server's answer still decides.
final class CreateVehicle implements UseCase<Vehicle, VehicleDraft> {
  const CreateVehicle(this._repository);

  final FleetWriter _repository;

  @override
  FutureEither<Vehicle> call(VehicleDraft params) async {
    final invalid = FleetRules.checkVehicle(params);
    if (invalid != null) return Left(invalid);
    return _repository.createVehicle(params);
  }
}
