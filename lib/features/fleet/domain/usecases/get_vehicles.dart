import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle.dart';
import 'package:heavens_architecture/features/fleet/domain/repositories/fleet_repository.dart';

/// Lists the vehicle register (`GET /vehicles`).
final class GetVehicles implements UseCase<Paged<Vehicle>, VehicleListQuery> {
  const GetVehicles(this._repository);

  final FleetReader _repository;

  @override
  FutureEither<Paged<Vehicle>> call(VehicleListQuery params) =>
      _repository.getVehicles(params);
}
