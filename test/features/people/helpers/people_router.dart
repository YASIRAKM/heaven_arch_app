import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/app/theme/app_theme.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/people/domain/repositories/employee_repository.dart';
import 'package:heavens_architecture/features/people/presentation/people_routes.dart';
import 'package:heavens_architecture/features/people/presentation/providers/people_providers.dart';

/// Pumps the real people routes in a router, as the shell mounts them, plus
/// stand-ins for the attendance and payroll targets of the handoffs.
Future<GoRouter> pumpPeopleRoutes(
  WidgetTester tester, {
  required String location,
  required EmployeeRepository repository,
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
      ...peopleRoutes(),
      GoRoute(
        path: AppRoutes.attendance,
        name: AppRoutes.attendanceName,
        builder: (context, state) => const Text('Attendance stand-in'),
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
        employeeRepositoryProvider.overrideWithValue(repository),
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
