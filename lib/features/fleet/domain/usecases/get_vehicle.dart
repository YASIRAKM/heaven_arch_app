import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle.dart';
import 'package:heavens_architecture/features/fleet/domain/repositories/fleet_repository.dart';

/// Loads one vehicle (`GET /vehicles/{vehicleId}`).
final class GetVehicle implements UseCase<Vehicle, String> {
  const GetVehicle(this._repository);

  final FleetReader _repository;

  @override
  FutureEither<Vehicle> call(String params) => _repository.getVehicle(params);
}
