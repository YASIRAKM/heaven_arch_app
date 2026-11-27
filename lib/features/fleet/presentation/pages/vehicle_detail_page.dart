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
import 'package:heavens_architecture/features/fleet/presentation/providers/fleet_form_options_controller.dart';
import 'package:heavens_architecture/features/fleet/presentation/providers/vehicle_detail_controllers.dart';
import 'package:heavens_architecture/features/fleet/presentation/widgets/vehicle_detail_view.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// `/operations/fleet/:vehicleId`. The period comes from the URL query.
class VehicleDetailPage extends ConsumerWidget {
  const VehicleDetailPage({
    required this.vehicleId,
    this.period = const FleetPeriod(),
    this.returnContext,
    super.key,
  });

  final String vehicleId;
  final FleetPeriod period;
  final ReturnContext? returnContext;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canManage = canManageFleet(ref.watch(currentUserRoleProvider));
    final ledgerQuery = VehicleLedgerQuery(
      vehicleId: vehicleId,
      period: period,
    );
    final vehicle = ref.watch(vehicleDetailControllerProvider(vehicleId));
    final current = vehicle.value;
    // Project names for allocated entries come from the form choices, which
    // only managers load; fleet is a manager-only module on the server.
    final projectNames = canManage
        ? ref
              .watch(fleetFormOptionsControllerProvider)
              .whenData((o) => {for (final p in o.projects) p.id: p.name})
        : const AsyncData<Map<String, String>>({});
    final back = returnContext;

    return VehicleDetailView(
      vehicle: vehicle,
      ledger: ref.watch(vehicleLedgerControllerProvider(ledgerQuery)),
      projectNames: projectNames,
      onRetryProjectNames: () =>
          ref.invalidate(fleetFormOptionsControllerProvider),
      returnContext: back,
      onReturn: back == null ? null : () => context.go(back.path),
      onBack: () => context.goNamed(AppRoutes.fleetName),
      onRetry: () => ref.invalidate(vehicleDetailControllerProvider(vehicleId)),
      onRetryLedger: () =>
          ref.invalidate(vehicleLedgerControllerProvider(ledgerQuery)),
      onChangePeriod: () async {
        final picked = await pickFleetPeriod(context, period);
        if (picked == null || !context.mounted) return;
        context.goNamed(
          AppRoutes.vehicleDetailName,
          pathParameters: {RouteParams.vehicleId: vehicleId},
          queryParameters: {
            ...GoRouterState.of(context).uri.queryParameters,
            ...FleetRouteQuery.encode(period: picked),
          },
        );
      },
      onOpenProject: (projectId) => context.go(
        handoffLocation(
          AppRoutes.projectWorkspace.replaceFirst(
            ':${RouteParams.projectId}',
            Uri.encodeComponent(projectId),
          ),
          returnTo: ReturnContext(
            path: GoRouterState.of(context).uri.toString(),
            label: current?.name ?? 'vehicle',
          ),
        ),
      ),
      onOpenAttachment: (attachmentId) => context.goNamed(
        AppRoutes.fileViewerName,
        pathParameters: {RouteParams.fileId: attachmentId},
        queryParameters: ReturnContext(
          path: GoRouterState.of(context).uri.toString(),
          label: current?.name ?? 'vehicle',
        ).toQueryParameters(),
      ),
      onEditVehicle: canManage && current != null
          ? () => unawaited(showVehicleEditor(context, existing: current))
          : null,
      onRecordEntry: canManage && current != null
          ? () => unawaited(
              showVehicleTransactionEditor(context, vehicle: current),
            )
          : null,
      onCorrectEntry: canManage
          ? (entry) => unawaited(
              showVehicleTransactionEditor(
                context,
                vehicle: current,
                existing: entry,
              ),
            )
          : null,
      onVoidEntry: canManage
          ? (entry) =>
                unawaited(showVoidVehicleTransaction(context, entry: entry))
          : null,
    );
  }
}
