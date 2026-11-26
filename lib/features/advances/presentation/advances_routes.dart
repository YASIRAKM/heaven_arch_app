import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/advances/presentation/pages/advances_page.dart';

/// Routes owned by the advances module. `app_router.dart` mounts them in their
/// destination's branch; this module edits only this file, taking every path
/// and name from `AppRoutes` (see `docs/features/foundation/f11-shell.md`).
///
/// The API has no detail GET for advances, so there is one route; the flow,
/// project, employee and filter are query parameters (`AdvancesQuery`).
List<RouteBase> advancesRoutes() => [
  GoRoute(
    path: AppRoutes.advances,
    name: AppRoutes.advancesName,
    builder: (context, state) => AdvancesPage(uri: state.uri),
  ),
];
