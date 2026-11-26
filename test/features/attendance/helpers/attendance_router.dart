import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/app/theme/app_theme.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/attendance/domain/repositories/attendance_lookup_repository.dart';
import 'package:heavens_architecture/features/attendance/domain/repositories/attendance_repository.dart';
import 'package:heavens_architecture/features/attendance/presentation/attendance_routes.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_providers.dart';

/// Pumps the real attendance routes in a router, as the shell mounts them,
/// plus stand-ins for the employee and payroll targets of the handoffs.
Future<GoRouter> pumpAttendanceRoutes(
  WidgetTester tester, {
  required String location,
  required AttendanceRepository repository,
  required AttendanceLookupRepository lookups,
  UserRole? role = UserRole.owner,
  Size size = const Size(1280, 900),
  List<Override> overrides = const [],
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  final router = GoRouter(
    initialLocation: location,
    routes: [
      ...attendanceRoutes(),
      GoRoute(
        path: AppRoutes.employeeDetail,
        name: AppRoutes.employeeDetailName,
        builder: (context, state) => Text(
          'Employee ${state.pathParameters[RouteParams.employeeId]}',
        ),
      ),
      GoRoute(
        path: AppRoutes.payroll,
        name: AppRoutes.payrollName,
        builder: (context, state) => const Text('Payroll stand-in'),
      ),
    ],
  );
  addTearDown(router.dispose);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        attendanceRepositoryProvider.overrideWithValue(repository),
        attendanceLookupRepositoryProvider.overrideWithValue(lookups),
        currentUserRoleProvider.overrideWithValue(role),
        ...overrides,
      ],
      child: MaterialApp.router(
        theme: AppTheme.light(),
        routerConfig: router,
        builder: (context, child) => Scaffold(body: child),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return router;
}

/// The current location, including the query.
String locationOf(GoRouter router) =>
    router.routerDelegate.currentConfiguration.uri.toString();
