import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_lookup_option.dart';
import 'package:heavens_architecture/features/equipment/domain/repositories/equipment_lookup_repository.dart';

/// Projects a record can be allocated to.
final class GetEquipmentProjectOptions
    implements UseCase<List<EquipmentLookupOption>, NoParams> {
  const GetEquipmentProjectOptions(this._repository);

  final EquipmentLookupRepository _repository;

  @override
  FutureEither<List<EquipmentLookupOption>> call(NoParams params) =>
      _repository.getProjectOptions();
}
