import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_lookup_option.dart';
import 'package:heavens_architecture/features/equipment/domain/repositories/equipment_lookup_repository.dart';

/// Active cash and bank accounts.
final class GetEquipmentCashAccountOptions
    implements UseCase<List<EquipmentLookupOption>, NoParams> {
  const GetEquipmentCashAccountOptions(this._repository);

  final EquipmentLookupRepository _repository;

  @override
  FutureEither<List<EquipmentLookupOption>> call(NoParams params) =>
      _repository.getCashAccountOptions();
}
