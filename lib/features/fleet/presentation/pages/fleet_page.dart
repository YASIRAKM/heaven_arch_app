import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/presentation/fleet_labels.dart';
import 'package:heavens_architecture/features/fleet/presentation/fleet_route_query.dart';
import 'package:heavens_architecture/features/fleet/presentation/pages/fleet_dialogs.dart';
import 'package:heavens_architecture/features/fleet/presentation/providers/fleet_list_controllers.dart';
import 'package:heavens_architecture/features/fleet/presentation/widgets/fleet_list_view.dart';

/// `/operations/fleet`. The status filter and period come from the URL query.
class FleetPage extends ConsumerWidget {
  const FleetPage({
    this.statusFilter = VehicleStatusFilter.all,
    this.period = const FleetPeriod(),
    super.key,
  });

  final VehicleStatusFilter statusFilter;
  final FleetPeriod period;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = statusFilter.status;
    final canManage = canManageFleet(ref.watch(currentUserRoleProvider));
    final query = ref.watch(vehicleListQueryControllerProvider(status));

    void go({VehicleStatusFilter? filter, FleetPeriod? newPeriod}) =>
        context.goNamed(
          AppRoutes.fleetName,
          queryParameters: FleetRouteQuery.encode(
            filter: filter ?? statusFilter,
            period: newPeriod ?? period,
          ),
        );

    return FleetListView(
      vehicles: ref.watch(vehicleListControllerProvider(status)),
      report: ref.watch(fleetReportControllerProvider(period)),
      onRetryReport: () =>
          ref.invalidate(fleetReportControllerProvider(period)),
      activeVehicleCount: ref.watch(activeVehicleCountControllerProvider),
      onRetryActiveCount: () =>
          ref.invalidate(activeVehicleCountControllerProvider),
      search: query.search ?? '',
      statusFilter: statusFilter,
      onSearchChanged: (text) => ref
          .read(vehicleListQueryControllerProvider(status).notifier)
          .search(text),
      onStatusFilterChanged: (filter) => go(filter: filter),
      onPageChanged: (page) => ref
          .read(vehicleListQueryControllerProvider(status).notifier)
          .goToPage(page),
      onOpenVehicle: (vehicle) => context.goNamed(
        AppRoutes.vehicleDetailName,
        pathParameters: {RouteParams.vehicleId: vehicle.id},
        queryParameters: FleetRouteQuery.encode(period: period),
      ),
      onChangePeriod: () async {
        final picked = await pickFleetPeriod(context, period);
        if (picked != null && context.mounted) go(newPeriod: picked);
      },
      onRetry: () => ref
        ..invalidate(vehicleListControllerProvider(status))
        ..invalidate(fleetReportControllerProvider(period))
        ..invalidate(activeVehicleCountControllerProvider),
      onAddVehicle: canManage
          ? () => unawaited(showVehicleEditor(context))
          : null,
      onRecordEntry: canManage
          ? () => unawaited(showVehicleTransactionEditor(context))
          : null,
    );
  }
}
