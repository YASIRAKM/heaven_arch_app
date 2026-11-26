import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_lookup_option.dart';
import 'package:heavens_architecture/features/fleet/domain/repositories/fleet_lookup_repository.dart';

/// Active cash and bank accounts for an entry.
final class GetFleetCashAccountOptions
    implements UseCase<List<FleetLookupOption>, NoParams> {
  const GetFleetCashAccountOptions(this._repository);

  final FleetLookupRepository _repository;

  @override
  FutureEither<List<FleetLookupOption>> call(NoParams params) =>
      _repository.getCashAccountOptions();
}
