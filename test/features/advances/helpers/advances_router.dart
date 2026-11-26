import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/app/theme/app_theme.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/advances/domain/repositories/advances_repositories.dart';
import 'package:heavens_architecture/features/advances/presentation/advances_routes.dart';
import 'package:heavens_architecture/features/advances/presentation/providers/advances_providers.dart';

import 'advances_mocks.dart';

/// Pumps the real advances route in a router, as the shell mounts it, plus
/// stand-ins for the project workspace and cashbook links.
Future<GoRouter> pumpAdvancesRoutes(
  WidgetTester tester, {
  required String location,
  required ClientAdvancesRepository clients,
  required EmployeeAdvancesRepository employees,
  required CashAccountsRepository accounts,
  UserRole? role = UserRole.owner,
  Size size = const Size(1280, 900),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  GoRoute stub(String path, String name) => GoRoute(
    path: path,
    name: name,
    builder: (context, state) => Text('Stub $name ${state.uri}'),
  );

  final router = GoRouter(
    initialLocation: location,
    routes: [
      ...advancesRoutes(),
      stub(AppRoutes.projectWorkspaceTab, AppRoutes.projectWorkspaceTabName),
      stub(AppRoutes.cashbook, AppRoutes.cashbookName),
    ],
  );
  addTearDown(router.dispose);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        clientAdvancesRepositoryProvider.overrideWithValue(clients),
        employeeAdvancesRepositoryProvider.overrideWithValue(employees),
        cashAccountsRepositoryProvider.overrideWithValue(accounts),
        idempotencyKeyGeneratorProvider.overrideWithValue(
          SequenceKeyGenerator(),
        ),
        currentUserRoleProvider.overrideWithValue(role),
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
