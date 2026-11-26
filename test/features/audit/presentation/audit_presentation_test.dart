import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/theme/app_theme.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/audit/domain/entities/audit_event.dart';
import 'package:heavens_architecture/features/audit/domain/entities/audit_query.dart';
import 'package:heavens_architecture/features/audit/domain/repositories/audit_repository.dart';
import 'package:heavens_architecture/features/audit/presentation/audit_routes.dart';
import 'package:heavens_architecture/features/audit/presentation/models/audit_filter.dart';
import 'package:heavens_architecture/features/audit/presentation/providers/audit_log_controller.dart';
import 'package:heavens_architecture/features/audit/presentation/providers/audit_providers.dart';
import 'package:heavens_architecture/features/audit/presentation/widgets/audit_log_view.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/pump_app.dart';
import '../fixtures/audit_fixtures.dart';

class _MockAuditRepository extends Mock implements AuditRepository {}

void main() {
  late _MockAuditRepository repository;

  setUpAll(() => registerFallbackValue(const AuditQuery()));

  setUp(() {
    repository = _MockAuditRepository();
    when(
      () => repository.getAuditEvents(any()),
    ).thenAnswer((_) async => Right(pageOf([reopened], pages: 2)));
  });

  group('AuditFilter', () {
    test('reads and writes the URL query', () {
      final filter = AuditFilter.fromQuery(const {
        'entityType': 'Project',
        'action': ' project. ',
        'from': '2026-10-01',
        'to': 'not-a-date',
        'page': '3',
      });

      expect(filter.entityType, 'Project');
      expect(filter.action, 'project.');
      expect(filter.from, DateTime.utc(2026, 10));
      expect(filter.to, isNull);
      expect(filter.page, 3);
      expect(filter.toQuery(), {
        'entityType': 'Project',
        'action': 'project.',
        'from': '2026-10-01',
        'page': '3',
      });
    });

    test('turns calendar days into the local start and end of day in UTC', () {
      final query = AuditFilter(
        from: DateTime.utc(2026, 10),
        to: DateTime.utc(2026, 10, 31),
      ).toAuditQuery();

      expect(query.fromUtc, DateTime(2026, 10).toUtc());
      expect(query.toUtc, DateTime(2026, 10, 31, 23, 59, 59, 999).toUtc());
      expect(query.page, const PageRequest());
    });

    test('flags a backwards period', () {
      expect(
        AuditFilter(
          from: DateTime.utc(2026, 11),
          to: DateTime.utc(2026, 10),
        ).hasInvalidRange,
        isTrue,
      );
    });
  });

  group('AuditLogController', () {
    ProviderContainer container() => ProviderContainer.test(
      overrides: [auditRepositoryProvider.overrideWithValue(repository)],
    );

    test('goes from loading to the page, sending the filter', () async {
      final c = container();
      const filter = AuditFilter(action: 'project.', page: 2);
      final sub = c.listen(auditLogControllerProvider(filter), (_, _) {});
      addTearDown(sub.close);

      expect(c.read(auditLogControllerProvider(filter)).isLoading, isTrue);
      final page = await c.read(auditLogControllerProvider(filter).future);

      expect(page.items, [reopened]);
      verify(
        () => repository.getAuditEvents(
          const AuditQuery(
            page: PageRequest(page: 2),
            action: 'project.',
          ),
        ),
      ).called(1);
    });

    test('goes from loading to the failure, without retrying', () async {
      const failure = Failure.forbidden(message: 'Not allowed');
      when(
        () => repository.getAuditEvents(any()),
      ).thenAnswer(
        (_) async => const Left<Failure, Paged<AuditEvent>>(failure),
      );
      final c = container();
      const filter = AuditFilter();
      final sub = c.listen(auditLogControllerProvider(filter), (_, _) {});
      addTearDown(sub.close);

      await expectLater(
        c.read(auditLogControllerProvider(filter).future),
        throwsA(failure),
      );
      verify(() => repository.getAuditEvents(any())).called(1);
    });
  });

  group('AuditLogView', () {
    Future<void> pumpView(
      WidgetTester tester, {
      required AsyncValue<Paged<AuditEvent>> events,
      bool refused = false,
      AuditFilter filter = const AuditFilter(),
      ValueChanged<AuditFilter>? onApply,
      ValueChanged<int>? onPage,
      Size size = const Size(1280, 900),
    }) async {
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpApp(
        Scaffold(
          body: AuditLogView(
            filter: filter,
            events: events,
            isRefused: refused,
            onApplyFilter: onApply ?? (_) {},
            onPage: onPage ?? (_) {},
            onRetry: () {},
          ),
        ),
      );
    }

    testWidgets('shows loading', (tester) async {
      await pumpView(tester, events: const AsyncLoading());

      expect(find.text('Loading audit log'), findsOneWidget);
    });

    testWidgets('shows events and pages to older entries', (tester) async {
      int? page;
      await pumpView(
        tester,
        events: AsyncData(pageOf([reopened], pages: 2)),
        onPage: (p) => page = p,
      );

      expect(find.text('project.reopened'), findsOneWidget);
      await tester.tap(find.text('Older'));
      expect(page, 2);
    });

    testWidgets('expands an event to show reason and snapshots', (
      tester,
    ) async {
      await pumpView(tester, events: AsyncData(pageOf([reopened])));

      await tester.tap(find.text('project.reopened'));
      await tester.pumpAndSettle();

      expect(find.text('Client requested extra work'), findsOneWidget);
      expect(find.text('{"status":2}'), findsOneWidget);
    });

    testWidgets('shows distinct empty copy when filtered', (tester) async {
      await pumpView(
        tester,
        events: AsyncData(pageOf(const [])),
        filter: const AuditFilter(action: 'bill.'),
      );

      expect(find.text('No matching entries'), findsOneWidget);
    });

    testWidgets('shows a forbidden failure without retry', (tester) async {
      await pumpView(
        tester,
        events: const AsyncError(
          Failure.forbidden(message: 'Owner or Administrator only'),
          StackTrace.empty,
        ),
      );

      expect(find.text('Not available'), findsOneWidget);
      expect(find.text('Try again'), findsNothing);
    });

    testWidgets('explains the role limit instead of filters', (tester) async {
      await pumpView(tester, events: const AsyncLoading(), refused: true);

      expect(find.textContaining('Owner and Administrators only'), findsOne);
      expect(find.text('Apply filters'), findsNothing);
    });

    testWidgets('applies typed filters', (tester) async {
      AuditFilter? applied;
      await pumpView(
        tester,
        events: AsyncData(pageOf([reopened])),
        onApply: (f) => applied = f,
      );

      await tester.enterText(
        find.widgetWithText(TextField, 'Entity type'),
        'Project',
      );
      await tester.tap(find.text('Apply filters'));

      expect(applied?.entityType, 'Project');
    });

    testWidgets('fits 320 wide at 2x text', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await pumpView(
        tester,
        events: AsyncData(pageOf([reopened])),
        size: const Size(320, 800),
      );

      expect(tester.takeException(), isNull);
    });
  });

  group('AuditLogPage', () {
    Future<GoRouter> pumpRoute(
      WidgetTester tester, {
      required String location,
      UserRole role = UserRole.owner,
    }) async {
      final router = GoRouter(
        initialLocation: location,
        routes: auditRoutes(path: '/account/audit', name: 'audit-log'),
      );
      addTearDown(router.dispose);
      tester.view
        ..physicalSize = const Size(1280, 900)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            auditRepositoryProvider.overrideWithValue(repository),
            currentUserRoleProvider.overrideWithValue(role),
          ],
          child: MaterialApp.router(
            theme: AppTheme.light(),
            routerConfig: router,
          ),
        ),
      );
      await tester.pumpAndSettle();
      return router;
    }

    testWidgets('reads the filters from the URL', (tester) async {
      await pumpRoute(
        tester,
        location: '/account/audit?action=project.&page=2',
      );

      expect(find.text('project.reopened'), findsOneWidget);
      final query =
          verify(
                () => repository.getAuditEvents(captureAny()),
              ).captured.single
              as AuditQuery;
      expect(query.action, 'project.');
      expect(query.page.page, 2);
    });

    testWidgets('applying filters navigates back to page 1', (tester) async {
      final router = await pumpRoute(
        tester,
        location: '/account/audit?page=2',
      );

      await tester.enterText(
        find.widgetWithText(TextField, 'Action starts with'),
        'bill.',
      );
      await tester.tap(find.text('Apply filters'));
      await tester.pumpAndSettle();

      expect(
        router.routeInformationProvider.value.uri.toString(),
        '/account/audit?action=bill.',
      );
    });

    testWidgets('does not call the API for a site supervisor', (tester) async {
      await pumpRoute(
        tester,
        location: '/account/audit',
        role: UserRole.siteSupervisor,
      );

      expect(find.textContaining('Owner and Administrators only'), findsOne);
      verifyNever(() => repository.getAuditEvents(any()));
    });
  });
}
