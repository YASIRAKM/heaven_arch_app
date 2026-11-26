import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/app/theme/app_theme.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_project.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_status.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_summary.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_template.dart';
import 'package:heavens_architecture/features/quotations/domain/repositories/quotations_repository.dart';
import 'package:heavens_architecture/features/quotations/presentation/providers/quotations_providers.dart';
import 'package:heavens_architecture/features/quotations/presentation/quotations_routes.dart';
import 'package:mocktail/mocktail.dart';

import '../fixtures/quotation_fixtures.dart';
import '../quotation_mocks.dart';

/// Registers the fallback values `any()` needs for the repository's params.
void registerQuotationFallbacks() {
  registerFallbackValue(draft());
  registerFallbackValue(IdempotencyKey('fallback'));
  registerFallbackValue(const PageRequest());
}

/// A repository whose reads all succeed: one project (closed when
/// [projectClosed]), [rows] for it and [detail] for every quotation id.
MockQuotationsRepository stubbedRepository({
  List<QuotationSummary>? rows,
  Quotation? detail,
  bool projectClosed = false,
}) {
  final repository = MockQuotationsRepository();
  when(() => repository.getProject(any())).thenAnswer(
    (_) async => Right<Failure, QuotationProject>(
      project.copyWith(isClosed: projectClosed),
    ),
  );
  when(() => repository.searchProjects(any())).thenAnswer(
    (_) async => const Right<Failure, Paged<QuotationProject>>(
      Paged(
        items: [project],
        page: 1,
        pageSize: 200,
        totalCount: 1,
        totalPages: 1,
      ),
    ),
  );
  when(() => repository.getProjectQuotations(any())).thenAnswer(
    (_) async => Right<Failure, List<QuotationSummary>>(
      rows ??
          [
            summary(status: QuotationStatus.submitted),
            summary(
              id: 'q2',
              number: 'QT-2049',
              title: 'Electrical variation',
              total: '218000',
            ),
          ],
    ),
  );
  when(() => repository.getQuotation(any())).thenAnswer(
    (_) async => Right<Failure, Quotation>(detail ?? quotation()),
  );
  when(repository.getTemplates).thenAnswer(
    (_) async => Right<Failure, List<QuotationTemplate>>([template()]),
  );
  return repository;
}

/// Pumps the real quotations routes as the shell mounts them, plus a stand-in
/// project workspace so the handoff can be followed.
Future<GoRouter> pumpQuotationsRoutes(
  WidgetTester tester, {
  required String location,
  required QuotationsRepository repository,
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
      ...quotationsRoutes(),
      GoRoute(
        path: AppRoutes.projectWorkspaceTab,
        name: AppRoutes.projectWorkspaceTabName,
        builder: (context, state) => Text(
          'Workspace ${state.pathParameters[RouteParams.projectId]} '
          'tab ${state.pathParameters[RouteParams.tab]} '
          'back to ${state.uri.queryParameters[RouteQuery.returnTo]}',
        ),
      ),
    ],
  );
  addTearDown(router.dispose);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        quotationsRepositoryProvider.overrideWithValue(repository),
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
