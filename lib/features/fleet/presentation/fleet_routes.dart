import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/fleet/presentation/fleet_route_query.dart';
import 'package:heavens_architecture/features/fleet/presentation/pages/fleet_page.dart';
import 'package:heavens_architecture/features/fleet/presentation/pages/vehicle_detail_page.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// Routes owned by the fleet module. `app_router.dart` mounts them in their
/// destination's branch; this module edits only this file, taking every path
/// and name from `AppRoutes` (see `docs/features/foundation/f11-shell.md`).
///
/// Query parameters: `status` (register filter), `from` and `to`
/// (`yyyy-MM-dd` period), plus the handoff `returnTo` / `returnLabel`.
List<RouteBase> fleetRoutes() => [
  GoRoute(
    path: AppRoutes.fleet,
    name: AppRoutes.fleetName,
    builder: (context, state) {
      final query = state.uri.queryParameters;
      return FleetPage(
        statusFilter: FleetRouteQuery.statusFilter(query),
        period: FleetRouteQuery.period(query),
      );
    },
    routes: [
      GoRoute(
        path: AppRoutes.vehicleDetailSegment,
        name: AppRoutes.vehicleDetailName,
        builder: (context, state) => VehicleDetailPage(
          vehicleId: state.pathParameters[RouteParams.vehicleId] ?? '',
          period: FleetRouteQuery.period(state.uri.queryParameters),
          returnContext: ReturnContext.fromUri(state.uri),
        ),
      ),
    ],
  ),
];
