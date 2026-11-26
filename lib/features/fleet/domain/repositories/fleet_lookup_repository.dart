import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_lookup_option.dart';

/// Choices for the entry form: projects (`GET /projects`) and cash accounts
/// (`GET /cash-accounts`).
abstract interface class FleetLookupRepository {
  FutureEither<List<FleetLookupOption>> getProjectOptions();

  FutureEither<List<FleetLookupOption>> getCashAccountOptions();
}
