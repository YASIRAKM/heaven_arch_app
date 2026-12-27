import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/app/theme/app_theme.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_ledger.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_records.dart';
import 'package:heavens_architecture/features/projects/presentation/pages/project_workspace_page.dart';
import 'package:heavens_architecture/features/projects/presentation/projects_routes.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/projects_providers.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/workspace_action_launcher.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/projects_fixtures.dart';
import '../../helpers/projects_mocks.dart';
import '../../helpers/projects_router.dart';

void main() {
  late MockProjectsRepository projects;
  late MockProjectWorkspaceRepository workspace;
  late MockProjectAccessRepository access;

  setUpAll(() => registerFallbackValue(DateTime.utc(2000)));

  setUp(() {
    projects = MockProjectsRepository();
    workspace = MockProjectWorkspaceRepository();
    access = MockProjectAccessRepository();
    when(
      () => projects.getProject(projectId),
    ).thenAnswer((_) async => Right<Failure, ProjectDetail>(sampleDetail()));
    when(
      () => workspace.getLedger(
        projectId: projectId,
        from: any(named: 'from'),
        to: any(named: 'to'),
      ),
    ).thenAnswer((_) async => Right<Failure, ProjectLedger>(sampleLedger()));
    when(() => workspace.listQuotations(projectId)).thenAnswer(
      (_) async => Right<Failure, List<ProjectQuotation>>([sampleQuotation()]),
    );
    when(
      () => workspace.listBills(
        projectId: projectId,
        page: any(named: 'page'),
      ),
    ).thenAnswer(
      (_) async => Right<Failure, Paged<ProjectBill>>(onePage([sampleBill()])),
    );
    when(() => workspace.listSettlements(projectId)).thenAnswer(
      (_) async =>
          Right<Failure, List<ProjectSettlement>>([sampleSettlement()]),
    );
    when(() => workspace.getSettlementPreview(projectId)).thenAnswer(
      (_) async =>
          Right<Failure, ProjectSettlement>(sampleSettlement(id: null)),
    );
    when(() => access.listAssignments(projectId)).thenAnswer(
      (_) async =>
          Right<Failure, List<ProjectAssignment>>([sampleAssignment()]),
    );
    when(access.listMembers).thenAnswer(
      (_) async => const Right<Failure, List<BusinessMember>>([sampleMember]),
    );
  });

  Future<GoRouter> pump(
    WidgetTester tester, {
    String tab = '',
    UserRole? role = UserRole.owner,
    Size size = const Size(1280, 900),
    WorkspaceActionLauncher? launcher,
  }) => pumpProjectsRoutes(
    tester,
    location: '/projects/$projectId/workspace$tab',
    projects: projects,
    workspace: workspace,
    access: access,
    role: role,
    size: size,
    overrides: [
      if (launcher != null)
        workspaceActionLauncherProvider.overrideWithValue(launcher),
    ],
  );

  for (final size in const [Size(400, 900), Size(1280, 900)]) {
    testWidgets('shows the overview at ${size.width.toInt()} wide', (
      tester,
    ) async {
      await pump(tester, size: size);

      expect(find.text('Greenfield Residence'), findsWidgets);
      expect(find.text('Remaining project credit'), findsOneWidget);
      // The access card sits below the fold of the lazy section list. Pin
      // the list's element: the balance card it is found by scrolls away.
      final list = find
          .ancestor(
            of: find.text('Remaining project credit'),
            matching: find.byType(Scrollable),
          )
          .evaluate()
          .first;
      await tester.scrollUntilVisible(
        find.text('Suresh Supervisor'),
        300,
        scrollable: find.byElementPredicate((e) => identical(e, list)),
      );
      expect(find.text('Suresh Supervisor'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('shows not found with a way back', (tester) async {
    when(() => projects.getProject(projectId)).thenAnswer(
      (_) async => const Left<Failure, ProjectDetail>(
        Failure.notFound(message: 'Project not found.'),
      ),
    );

    await pump(tester);

    expect(find.text("Not found, or you don't have access."), findsWidgets);
    expect(find.text('Back to projects'), findsOneWidget);
  });

  testWidgets('the ledger tab deep-links and lists entries', (tester) async {
    await pump(tester, tab: '/ledger');

    expect(find.text('Client advance received'), findsWidgets);
  });

  testWidgets('a site supervisor never loads settlements', (tester) async {
    await pump(tester, tab: '/settlements', role: UserRole.siteSupervisor);

    verifyNever(() => workspace.listSettlements(any()));
    verifyNever(() => workspace.getSettlementPreview(any()));
  });

  testWidgets('a supervisor does not load business members', (tester) async {
    await pump(tester, role: UserRole.siteSupervisor);

    verifyNever(access.listMembers);
  });

  testWidgets('Add project credit hands off to Advances with a way back', (
    tester,
  ) async {
    final router = await pump(tester);

    await tester.tap(find.text('Add project credit').first);
    await tester.pumpAndSettle();

    final location = Uri.parse(locationOf(router));
    expect(location.path, '/money/advances');
    expect(location.queryParameters['flow'], 'client');
    expect(location.queryParameters['projectId'], projectId);
    expect(location.queryParameters['action'], 'record');
    final back = Uri.parse(location.queryParameters['returnTo']!);
    expect(back.path, '/projects/$projectId/workspace');
    // No refresh marker: F13's LedgerRevision refreshes the workspace.
    expect(back.queryParameters.containsKey('returned'), isFalse);
  });

  testWidgets('a ledger write in another module re-fetches the balance', (
    tester,
  ) async {
    await pump(tester);
    clearInteractions(projects);

    ProviderScope.containerOf(
      tester.element(find.byType(ProjectWorkspacePage)),
    ).read(ledgerRevisionProvider.notifier).bump();
    await tester.pumpAndSettle();

    verify(() => projects.getProject(projectId)).called(greaterThan(0));
  });

  testWidgets(
    'coming back through the shell nav re-fetches the balance and ledger',
    (tester) async {
      // The app shell is an indexed stack: the Projects branch stays mounted
      // while Money shows, so a receipt recorded there must not leave the
      // workspace on old figures when the user taps Projects again.
      late StatefulNavigationShell shell;
      final router = GoRouter(
        initialLocation: '/projects/$projectId/workspace',
        routes: [
          StatefulShellRoute.indexedStack(
            builder: (context, state, navigationShell) {
              shell = navigationShell;
              return navigationShell;
            },
            branches: [
              StatefulShellBranch(routes: projectsRoutes()),
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: AppRoutes.advances,
                    name: AppRoutes.advancesName,
                    builder: (context, state) => const Text('Money'),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            projectsRepositoryProvider.overrideWithValue(projects),
            projectWorkspaceRepositoryProvider.overrideWithValue(workspace),
            projectAccessRepositoryProvider.overrideWithValue(access),
            currentUserRoleProvider.overrideWithValue(UserRole.owner),
          ],
          child: MaterialApp.router(
            theme: AppTheme.light(),
            routerConfig: router,
            builder: (context, child) => Scaffold(body: child),
          ),
        ),
      );
      await tester.pumpAndSettle();
      verify(() => projects.getProject(projectId)).called(1);

      shell.goBranch(1);
      await tester.pumpAndSettle();
      expect(find.text('Money'), findsOneWidget);
      verifyNever(() => projects.getProject(projectId));

      shell.goBranch(0);
      await tester.pumpAndSettle();
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pumpAndSettle();

      verify(() => projects.getProject(projectId)).called(1);
      verify(
        () => workspace.getLedger(
          projectId: projectId,
          from: any(named: 'from'),
          to: any(named: 'to'),
        ),
      ).called(greaterThan(0));
    },
  );

  testWidgets('a closed project disables routine actions', (tester) async {
    when(() => projects.getProject(projectId)).thenAnswer(
      (_) async => Right<Failure, ProjectDetail>(
        sampleDetail(status: ProjectStatus.closed),
      ),
    );
    final router = await pump(tester);

    await tester.tap(find.text('Add project credit').first);
    await tester.pumpAndSettle();

    expect(
      Uri.parse(locationOf(router)).path,
      '/projects/$projectId/workspace',
    );
  });

  testWidgets(
    'workspace launcher runs quotation, credit, bill, settlement and debit directly in workspace',
    (tester) async {
      final calls = <String>[];
      final fakeLauncher = _FakeWorkspaceActionLauncher(calls);
      final router = await pump(tester, launcher: fakeLauncher);

      for (final pair in const [
        ('Add quotation', 'quotation'),
        ('Add project credit', 'credit'),
        ('Add material bill', 'bill'),
        ('Add settlement', 'settlement'),
      ]) {
        await tester.tap(find.text(pair.$1).first);
        await tester.pumpAndSettle();
        expect(calls.last, pair.$2);
        expect(
          Uri.parse(locationOf(router)).path,
          '/projects/$projectId/workspace',
        );
      }

      final debitButton = find.text('Add project debit').first;
      await tester.ensureVisible(debitButton);
      await tester.pumpAndSettle();
      await tester.tap(debitButton);
      await tester.pumpAndSettle();
      expect(
        find.text('Choose how to record a debit for Greenfield Residence'),
        findsOneWidget,
      );
      await tester.tap(find.text('Site expense'));
      await tester.pumpAndSettle();
      expect(calls.last, 'siteExpense');
      expect(
        Uri.parse(locationOf(router)).path,
        '/projects/$projectId/workspace',
      );
    },
  );

  testWidgets('hides duplicate in-page back button on compact mobile only', (
    tester,
  ) async {
    await pump(tester, size: const Size(400, 900));
    expect(find.widgetWithText(OutlinedButton, 'Projects'), findsNothing);

    await pump(tester);
    expect(find.widgetWithText(OutlinedButton, 'Projects'), findsOneWidget);
  });

  testWidgets(
    'Add project debit shows mobile AppBar BackButton instead of Close X',
    (tester) async {
      final router = await pump(tester, size: const Size(400, 900));

      final debitButton = find.text('Add project debit').first;
      await tester.ensureVisible(debitButton);
      await tester.pumpAndSettle();
      await tester.tap(debitButton);
      await tester.pumpAndSettle();

      expect(find.text('Add project debit'), findsWidgets);
      expect(
        find.descendant(
          of: find.byType(Dialog),
          matching: find.byType(BackButton),
        ),
        findsOneWidget,
      );
      expect(find.byTooltip('Close'), findsNothing);
      expect(find.widgetWithText(OutlinedButton, 'Close'), findsOneWidget);

      await tester.tap(
        find.descendant(
          of: find.byType(Dialog),
          matching: find.byType(BackButton),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(Dialog), findsNothing);
      expect(
        Uri.parse(locationOf(router)).path,
        '/projects/$projectId/workspace',
      );
    },
  );
}

final class _FakeWorkspaceActionLauncher implements WorkspaceActionLauncher {
  const _FakeWorkspaceActionLauncher(this.calls);

  final List<String> calls;

  @override
  Future<void> addBill(
    BuildContext context,
    WidgetRef ref, {
    required ProjectDetail detail,
    required VoidCallback onSaved,
  }) async {
    calls.add('bill');
    onSaved();
  }

  @override
  Future<void> addCredit(
    BuildContext context,
    WidgetRef ref, {
    required ProjectDetail detail,
    required VoidCallback onSaved,
  }) async {
    calls.add('credit');
    onSaved();
  }

  @override
  Future<void> addQuotation(
    BuildContext context,
    WidgetRef ref, {
    required ProjectDetail detail,
    required VoidCallback onSaved,
  }) async {
    calls.add('quotation');
    onSaved();
  }

  @override
  Future<void> addSettlement(
    BuildContext context,
    WidgetRef ref, {
    required ProjectDetail detail,
    required VoidCallback onSaved,
  }) async {
    calls.add('settlement');
    onSaved();
  }

  @override
  Future<void> addSiteExpense(
    BuildContext context,
    WidgetRef ref, {
    required ProjectDetail detail,
    required VoidCallback onSaved,
  }) async {
    calls.add('siteExpense');
    onSaved();
  }
}
