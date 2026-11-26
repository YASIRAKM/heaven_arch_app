import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/equipment/presentation/equipment_route_query.dart';
import 'package:heavens_architecture/features/equipment/presentation/pages/equipment_page.dart';
import 'package:heavens_architecture/features/equipment/presentation/pages/expense_detail_page.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// Routes owned by the equipment module. `app_router.dart` mounts them in
/// their destination's branch; this module edits only this file, taking every
/// path and name from `AppRoutes` (see `docs/features/foundation/f11-shell.md`).
///
/// Query parameters: `view` (equipment, overheads, site-expenses), `status`
/// (all, active, voided), plus the handoff `returnTo` / `returnLabel`.
List<RouteBase> equipmentRoutes() => [
  GoRoute(
    path: AppRoutes.equipment,
    name: AppRoutes.equipmentName,
    builder: (context, state) {
      final query = state.uri.queryParameters;
      return EquipmentPage(
        view: EquipmentRouteQuery.viewOf(query),
        statusFilter: EquipmentRouteQuery.statusFilterOf(query),
      );
    },
    routes: [
      GoRoute(
        path: AppRoutes.expenseDetailSegment,
        name: AppRoutes.expenseDetailName,
        builder: (context, state) => ExpenseDetailPage(
          expenseId: state.pathParameters[RouteParams.expenseId] ?? '',
          returnContext: ReturnContext.fromUri(state.uri),
        ),
      ),
    ],
  ),
];
