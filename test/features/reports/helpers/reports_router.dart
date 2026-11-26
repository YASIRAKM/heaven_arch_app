import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/theme/app_theme.dart';
import 'package:heavens_architecture/core/config/app_config.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/reports/domain/repositories/exports_repository.dart';
import 'package:heavens_architecture/features/reports/domain/repositories/report_lookup_repository.dart';
import 'package:heavens_architecture/features/reports/domain/repositories/reports_repository.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/reports_providers.dart';
import 'package:heavens_architecture/features/reports/presentation/reports_routes.dart';

/// Pumps the real reports routes in a router, as the shell mounts them.
Future<GoRouter> pumpReportsRoutes(
  WidgetTester tester, {
  required String location,
  required ReportsRepository reports,
  required ExportsRepository exports,
  required ReportLookupRepository lookups,
  UserRole? role = UserRole.owner,
  Size size = const Size(1280, 900),
  List<Override> overrides = const [],
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  final router = GoRouter(initialLocation: location, routes: reportsRoutes());
  addTearDown(router.dispose);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        reportsRepositoryProvider.overrideWithValue(reports),
        exportsRepositoryProvider.overrideWithValue(exports),
        reportLookupRepositoryProvider.overrideWithValue(lookups),
        currentUserRoleProvider.overrideWithValue(role),
        appConfigProvider.overrideWithValue(
          const AppConfig(
            flavor: AppFlavor.dev,
            apiBaseUrl: 'https://api.example.com/api/v1/',
          ),
        ),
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
