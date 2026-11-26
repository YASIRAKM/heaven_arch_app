import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/fleet/data/datasources/fleet_lookup_remote_data_source.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_lookup_option.dart';
import 'package:heavens_architecture/features/fleet/domain/repositories/fleet_lookup_repository.dart';

final class FleetLookupRepositoryImpl implements FleetLookupRepository {
  const FleetLookupRepositoryImpl(this._remote);

  final FleetLookupRemoteDataSource _remote;

  @override
  FutureEither<List<FleetLookupOption>> getProjectOptions() =>
      guard(_remote.getProjectOptions);

  @override
  FutureEither<List<FleetLookupOption>> getCashAccountOptions() =>
      guard(_remote.getCashAccountOptions);
}
