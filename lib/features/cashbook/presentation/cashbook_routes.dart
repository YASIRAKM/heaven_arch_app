import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/cashbook/presentation/pages/cashbook_page.dart';

/// Routes owned by the cashbook module. `app_router.dart` mounts them in their
/// destination's branch; this module edits only this file, taking every path
/// and name from `AppRoutes` (see `docs/features/foundation/f11-shell.md`).
///
/// The API has no entry detail GET, so there is one route; the tab, period,
/// account, filter, search and handoff source are query parameters
/// (`CashbookQuery`).
List<RouteBase> cashbookRoutes() => [
  GoRoute(
    path: AppRoutes.cashbook,
    name: AppRoutes.cashbookName,
    builder: (context, state) => CashbookPage(uri: state.uri),
  ),
];
