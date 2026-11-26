import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/reports/presentation/models/reports_route_state.dart';
import 'package:heavens_architecture/features/reports/presentation/pages/reports_page.dart';

/// Routes owned by the reports module. `app_router.dart` mounts them in their
/// destination's branch; this module edits only this file, taking every path
/// and name from `AppRoutes` (see `docs/features/foundation/f11-shell.md`).
///
/// One path: the catalogue tabs and every preview are chosen by query
/// parameters ([ReportsRouteState]), so each survives a web refresh.
List<RouteBase> reportsRoutes() => [
  GoRoute(
    path: AppRoutes.reports,
    name: AppRoutes.reportsName,
    builder: (context, state) =>
        ReportsPage(route: ReportsRouteState.fromUri(state.uri)),
  ),
];
