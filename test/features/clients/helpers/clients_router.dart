import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/app/theme/app_theme.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/clients/domain/repositories/clients_repository.dart';
import 'package:heavens_architecture/features/clients/presentation/clients_routes.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/clients_providers.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/projects_module_link.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/projects_repository.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/projects_providers.dart';

/// Pumps the real clients routes in a router, as the shell mounts them, plus
/// a stand-in for the project workspace so handoffs can be followed.
Future<GoRouter> pumpClientsRoutes(
  WidgetTester tester, {
  required String location,
  required ClientsRepository repository,
  required ProjectsRepository projects,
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
      ...clientsRoutes(),
      GoRoute(
        path: AppRoutes.projectWorkspace,
        name: AppRoutes.projectWorkspaceName,
        builder: (context, state) => Text(
          'Workspace ${state.pathParameters[RouteParams.projectId]} '
          'back to ${state.uri.queryParameters[RouteQuery.returnTo]}',
        ),
      ),
    ],
  );
  addTearDown(router.dispose);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        clientsRepositoryProvider.overrideWithValue(repository),
        projectsRepositoryProvider.overrideWithValue(projects),
        clientsProjectsRepositoryProvider.overrideWithValue(projects),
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
