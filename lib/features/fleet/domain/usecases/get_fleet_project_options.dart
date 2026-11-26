import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_lookup_option.dart';
import 'package:heavens_architecture/features/fleet/domain/repositories/fleet_lookup_repository.dart';

/// Projects an entry can be allocated to.
final class GetFleetProjectOptions
    implements UseCase<List<FleetLookupOption>, NoParams> {
  const GetFleetProjectOptions(this._repository);

  final FleetLookupRepository _repository;

  @override
  FutureEither<List<FleetLookupOption>> call(NoParams params) =>
      _repository.getProjectOptions();
}
