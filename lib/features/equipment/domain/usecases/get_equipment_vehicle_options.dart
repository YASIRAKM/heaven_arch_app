import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_lookup_option.dart';
import 'package:heavens_architecture/features/equipment/domain/repositories/equipment_lookup_repository.dart';

/// Vehicles an overhead can be linked to.
final class GetEquipmentVehicleOptions
    implements UseCase<List<EquipmentLookupOption>, NoParams> {
  const GetEquipmentVehicleOptions(this._repository);

  final EquipmentLookupRepository _repository;

  @override
  FutureEither<List<EquipmentLookupOption>> call(NoParams params) =>
      _repository.getVehicleOptions();
}
