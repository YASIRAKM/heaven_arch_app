import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/sync/data_revision.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_lookup_option.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/presentation/providers/async_result.dart';
import 'package:heavens_architecture/features/fleet/presentation/providers/fleet_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'fleet_form_options_controller.g.dart';

/// Choices for the entry form.
@immutable
final class FleetFormOptions {
  const FleetFormOptions({
    required this.vehicles,
    required this.projects,
    required this.cashAccounts,
  });

  final List<FleetLookupOption> vehicles;
  final List<FleetLookupOption> projects;
  final List<FleetLookupOption> cashAccounts;
}

/// Loads vehicles (first 200), projects (first 200) and active cash
/// accounts for the entry form. Loaded only when a manager opens a form.
@Riverpod(retry: noAutoRetry)
class FleetFormOptionsController extends _$FleetFormOptionsController {
  @override
  Future<FleetFormOptions> build() async {
    ref
      ..watch(ledgerRevisionProvider)
      ..watch(dataRevisionProvider(DataTopic.projects));
    final vehiclesFuture = ref
        .watch(getVehiclesProvider)
        .call(
          const VehicleListQuery(
            page: PageRequest(pageSize: PageRequest.maxPageSize),
          ),
        );
    final projectsFuture = ref
        .watch(getFleetProjectOptionsProvider)
        .call(const NoParams());
    final accountsFuture = ref
        .watch(getFleetCashAccountOptionsProvider)
        .call(const NoParams());
    final vehicles = await fleetResult(await vehiclesFuture);
    final projects = await fleetResult(await projectsFuture);
    final accounts = await fleetResult(await accountsFuture);
    return FleetFormOptions(
      vehicles: [
        for (final v in vehicles.items)
          FleetLookupOption(
            id: v.id,
            name: v.name,
            detail: v.registrationNumber,
          ),
      ],
      projects: projects,
      cashAccounts: accounts,
    );
  }
}
