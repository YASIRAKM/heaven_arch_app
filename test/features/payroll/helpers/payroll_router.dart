import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/app/theme/app_theme.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/utils/idempotency_key_generator.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_deduction_repository.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_lookup_repository.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_run_repository.dart';
import 'package:heavens_architecture/features/payroll/presentation/payroll_routes.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_providers.dart';

/// Hands out `key-1`, `key-2`, ... so a test can tell a reused key from a
/// new one.
final class CountingKeyGenerator implements IdempotencyKeyGenerator {
  int count = 0;

  @override
  IdempotencyKey generate() => IdempotencyKey('key-${++count}');
}

/// Pumps the real payroll routes in a router, as the shell mounts them,
/// plus stand-ins for the handoff targets (project workspace, cashbook).
Future<GoRouter> pumpPayrollRoutes(
  WidgetTester tester, {
  required String location,
  required PayrollRunRepository runs,
  required PayrollDeductionRepository deductions,
  required PayrollLookupRepository lookups,
  UserRole? role = UserRole.owner,
  Size size = const Size(1280, 900),
  IdempotencyKeyGenerator? keys,
  List<Override> overrides = const [],
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  final router = GoRouter(
    initialLocation: location,
    routes: [
      ...payrollRoutes(),
      GoRoute(
        path: AppRoutes.projectWorkspace,
        name: AppRoutes.projectWorkspaceName,
        builder: (context, state) => Text(
          'Workspace ${state.pathParameters[RouteParams.projectId]}',
        ),
      ),
      GoRoute(
        path: AppRoutes.cashbook,
        builder: (context, state) => const Text('Cashbook stand-in'),
      ),
    ],
  );
  addTearDown(router.dispose);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        payrollRunRepositoryProvider.overrideWithValue(runs),
        payrollDeductionRepositoryProvider.overrideWithValue(deductions),
        payrollLookupRepositoryProvider.overrideWithValue(lookups),
        currentUserRoleProvider.overrideWithValue(role),
        idempotencyKeyGeneratorProvider.overrideWithValue(
          keys ?? CountingKeyGenerator(),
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

/// The button (filled, outlined or text) that shows [label].
ButtonStyleButton buttonLabelled(WidgetTester tester, String label) =>
    tester.widget<ButtonStyleButton>(
      find
          .ancestor(
            of: find.text(label),
            matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
          )
          .first,
    );
