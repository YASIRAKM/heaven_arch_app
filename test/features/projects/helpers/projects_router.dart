import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/app/theme/app_theme.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_access_repository.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_attachments_repository.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_workspace_repository.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/projects_repository.dart';
import 'package:heavens_architecture/features/projects/presentation/projects_routes.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/projects_providers.dart';

/// Pumps the real projects routes in a router, as the shell mounts them,
/// plus stand-ins for the modules the workspace hands off to.
Future<GoRouter> pumpProjectsRoutes(
  WidgetTester tester, {
  required String location,
  required ProjectsRepository projects,
  required ProjectWorkspaceRepository workspace,
  required ProjectAccessRepository access,
  ProjectAttachmentsRepository? attachments,
  UserRole? role = UserRole.owner,
  Size size = const Size(1280, 900),
  List<Override> overrides = const [],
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
      ...projectsRoutes(),
      stub(AppRoutes.clientProfile, AppRoutes.clientProfileName),
      stub(AppRoutes.materials, AppRoutes.materialsName),
      stub(AppRoutes.quotations, AppRoutes.quotationsName),
      stub(AppRoutes.quotationDetail, AppRoutes.quotationDetailName),
      stub(AppRoutes.billDetail, AppRoutes.billDetailName),
      stub(AppRoutes.advances, AppRoutes.advancesName),
      stub(AppRoutes.settlement, AppRoutes.settlementName),
      stub(AppRoutes.settlementDetail, AppRoutes.settlementDetailName),
      stub(AppRoutes.reports, AppRoutes.reportsName),
    ],
  );
  addTearDown(router.dispose);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        projectsRepositoryProvider.overrideWithValue(projects),
        projectWorkspaceRepositoryProvider.overrideWithValue(workspace),
        projectAccessRepositoryProvider.overrideWithValue(access),
        if (attachments != null)
          projectAttachmentsRepositoryProvider.overrideWithValue(attachments),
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
