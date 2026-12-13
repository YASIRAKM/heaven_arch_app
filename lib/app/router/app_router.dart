import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/app_navigation.dart';
import 'package:heavens_architecture/app/router/app_shell.dart';
import 'package:heavens_architecture/app/router/auth_redirect.dart';
import 'package:heavens_architecture/app/router/not_found_page.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/app/router/shell_redirect.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/advances/presentation/advances_routes.dart';
import 'package:heavens_architecture/features/attendance/presentation/attendance_routes.dart';
import 'package:heavens_architecture/features/audit/presentation/audit_routes.dart';
import 'package:heavens_architecture/features/auth/presentation/auth_routes.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_controller.dart';
import 'package:heavens_architecture/features/bills/presentation/bills_routes.dart';
import 'package:heavens_architecture/features/business_settings/presentation/business_settings_routes.dart';
import 'package:heavens_architecture/features/cashbook/presentation/cashbook_routes.dart';
import 'package:heavens_architecture/features/clients/presentation/clients_routes.dart';
import 'package:heavens_architecture/features/dashboard/presentation/dashboard_routes.dart';
import 'package:heavens_architecture/features/equipment/presentation/equipment_routes.dart';
import 'package:heavens_architecture/features/files/presentation/files_routes.dart';
import 'package:heavens_architecture/features/fleet/presentation/fleet_routes.dart';
import 'package:heavens_architecture/features/materials/presentation/materials_routes.dart';
import 'package:heavens_architecture/features/payroll/presentation/payroll_routes.dart';
import 'package:heavens_architecture/features/people/presentation/people_routes.dart';
import 'package:heavens_architecture/features/projects/presentation/projects_routes.dart';
import 'package:heavens_architecture/features/quotations/presentation/quotations_routes.dart';
import 'package:heavens_architecture/features/reports/presentation/reports_routes.dart';
import 'package:heavens_architecture/features/settlement/presentation/settlement_routes.dart';
import 'package:heavens_architecture/features/vendors/presentation/vendors_routes.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

/// Composes each module's routes into its destination's branch. Modules own
/// their `<feature>_routes.dart`; this file only decides where they mount
/// (pattern in `docs/features/foundation/f11-shell.md`).
List<RouteBase> _routesFor(PrimaryDestination destination) =>
    switch (destination) {
      PrimaryDestination.home => dashboardRoutes(),
      PrimaryDestination.clients => clientsRoutes(),
      PrimaryDestination.projects => projectsRoutes(),
      PrimaryDestination.operations => [
        ...peopleRoutes(),
        ...attendanceRoutes(),
        ...materialsRoutes(),
        ...fleetRoutes(),
        ...equipmentRoutes(),
      ],
      PrimaryDestination.money => [
        ...quotationsRoutes(),
        ...billsRoutes(),
        ...advancesRoutes(),
        ...vendorsRoutes(),
        ...payrollRoutes(),
        ...cashbookRoutes(),
        ...reportsRoutes(),
        ...settlementRoutes(),
      ],
    };

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  // Re-runs the redirect when the session or the role changes: signing in
  // or out moves between the auth screens and the shell, and a role change
  // closes modules the new role cannot see.
  final changes = ValueNotifier<int>(0);
  ref
    ..listen(sessionControllerProvider, (_, _) => changes.value++)
    ..listen<UserRole?>(currentUserRoleProvider, (_, _) => changes.value++);

  final router = GoRouter(
    initialLocation: AppRoutes.home,
    debugLogDiagnostics: kDebugMode,
    refreshListenable: changes,
    redirect: (context, state) =>
        authRedirect(ref.read(sessionControllerProvider), state.uri) ??
        shellRedirect(state.uri.path, ref.read(currentUserRoleProvider)),
    routes: [
      ...authRoutes(),
      // Account-level areas with no prototype module: outside the shell,
      // beside the account routes, behind the same sign-in guard.
      ...businessSettingsRoutes(
        path: AppRoutes.businessSettings,
        name: AppRoutes.businessSettingsName,
      ),
      ...auditRoutes(path: AppRoutes.auditLog, name: AppRoutes.auditLogName),
      ...filesRoutes(
        path: AppRoutes.fileViewer,
        name: AppRoutes.fileViewerName,
        fileIdParam: RouteParams.fileId,
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => AppShell(
          navigationShell: navigationShell,
          location: state.uri.path,
        ),
        branches: [
          for (final destination in PrimaryDestination.values)
            StatefulShellBranch(
              initialLocation: destination.path,
              routes: _routesFor(destination),
            ),
        ],
      ),
    ],
    errorBuilder: (context, state) => NotFoundPage(location: state.uri.path),
  );
  ref.onDispose(() {
    router.dispose();
    changes.dispose();
  });
  return router;
}
