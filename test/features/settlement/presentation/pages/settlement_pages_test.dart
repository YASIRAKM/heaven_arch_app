import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/theme/app_theme.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/platform/platform_info.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/get_project.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/list_projects.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/reopen_project.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';
import 'package:heavens_architecture/features/settlement/presentation/providers/settlement_projects_link.dart';
import 'package:heavens_architecture/features/settlement/presentation/providers/settlement_providers.dart';
import 'package:heavens_architecture/features/settlement/presentation/settlement_routes.dart';
import 'package:heavens_architecture/shared/widgets/module/form/confirm_action_dialog.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/settlement_domain_fixtures.dart';
import '../../helpers/settlement_mocks.dart';

class _WebPlatformInfo implements PlatformInfo {
  const _WebPlatformInfo();

  @override
  bool get isWeb => true;

  @override
  bool get isMobile => false;

  @override
  bool get isDesktop => false;
}

void main() {
  late MockSettlementRepository settlements;
  late MockProjectsRepository projects;
  late MockSettlementCertificateRepository certificates;

  setUpAll(() {
    registerFallbackValue(const ProjectListQuery());
    registerFallbackValue(IdempotencyKey('fallback'));
  });

  setUp(() {
    settlements = MockSettlementRepository();
    projects = MockProjectsRepository();
    certificates = MockSettlementCertificateRepository();
    when(() => projects.listProjects(any())).thenAnswer(
      (_) async => Right<Failure, Paged<Project>>(
        Paged(
          items: [sampleProject()],
          page: 1,
          pageSize: 20,
          totalCount: 1,
          totalPages: 1,
        ),
      ),
    );
    when(
      () => projects.getProject(projectId),
    ).thenAnswer(
      (_) async => Right<Failure, ProjectDetail>(sampleProjectDetail()),
    );
    when(
      () => settlements.getPreview(projectId),
    ).thenAnswer((_) async => Right<Failure, Settlement>(samplePreview()));
    when(() => settlements.listForProject(projectId)).thenAnswer(
      (_) async => Right<Failure, List<Settlement>>([sampleDraft()]),
    );
    when(
      () => settlements.get(settlementId),
    ).thenAnswer((_) async => Right<Failure, Settlement>(sampleDraft()));
  });

  Future<GoRouter> pump(
    WidgetTester tester, {
    required String location,
    UserRole? role = UserRole.owner,
    Size size = const Size(1280, 900),
    bool isWeb = false,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: location,
      routes: settlementRoutes(),
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settlementRepositoryProvider.overrideWithValue(settlements),
          settlementCertificateRepositoryProvider.overrideWithValue(
            certificates,
          ),
          settlementProjectsListerProvider.overrideWithValue(
            ListProjects(projects),
          ),
          settlementProjectGetterProvider.overrideWithValue(
            GetProject(projects),
          ),
          settlementProjectReopenerProvider.overrideWithValue(
            ReopenProject(projects),
          ),
          idempotencyKeyGeneratorProvider.overrideWithValue(
            SequenceKeyGenerator(),
          ),
          currentUserRoleProvider.overrideWithValue(role),
          if (isWeb)
            platformInfoProvider.overrideWithValue(const _WebPlatformInfo()),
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

  String locationOf(GoRouter router) =>
      router.routerDelegate.currentConfiguration.uri.toString();

  for (final size in const [Size(400, 900), Size(1280, 900)]) {
    group('at ${size.width.toInt()} wide', () {
      testWidgets('lists projects with the URL status filter', (tester) async {
        await pump(
          tester,
          location: '/money/settlement?status=active',
          size: size,
        );

        expect(find.text('Villa - Whitefield'), findsWidgets);
        verify(
          () => projects.listProjects(
            const ProjectListQuery(status: ProjectStatus.active),
          ),
        ).called(1);
        expect(tester.takeException(), isNull);
      });

      testWidgets('shows a project reconciliation from the URL', (
        tester,
      ) async {
        await pump(
          tester,
          location: '/money/settlement?projectId=$projectId',
          size: size,
        );

        expect(find.text('Villa - Whitefield'), findsWidgets);
        verify(() => settlements.getPreview(projectId)).called(1);
        expect(tester.takeException(), isNull);
      });

      testWidgets('deep-links to a saved settlement', (tester) async {
        await pump(
          tester,
          location: '/money/settlement/$settlementId',
          size: size,
        );

        expect(find.text('ST-2026-0004'), findsWidgets);
        expect(tester.takeException(), isNull);
      });
    });
  }

  testWidgets('opening a project puts its id in the URL', (tester) async {
    final router = await pump(tester, location: '/money/settlement');

    await tester.tap(find.text('Open reconciliation').first);
    await tester.pumpAndSettle();

    expect(locationOf(router), contains('projectId=$projectId'));
  });

  testWidgets('shows not found for an unknown settlement', (tester) async {
    when(() => settlements.get('missing')).thenAnswer(
      (_) async => const Left<Failure, Settlement>(
        Failure.notFound(message: 'Settlement not found'),
      ),
    );

    await pump(tester, location: '/money/settlement/missing');

    expect(find.textContaining('Not found'), findsWidgets);
  });

  testWidgets('finalize sends one key and reuses it on retry', (tester) async {
    var calls = 0;
    when(
      () => settlements.finalize(
        settlementId: settlementId,
        key: any(named: 'key'),
      ),
    ).thenAnswer((_) async {
      calls++;
      return calls == 1
          ? const Left<Failure, Settlement>(
              Failure.network(message: 'Offline'),
            )
          : Right<Failure, Settlement>(sampleFinalized());
    });
    await pump(tester, location: '/money/settlement/$settlementId');

    await tester.tap(find.text('Finalize & close project').first);
    await tester.pumpAndSettle();
    expect(find.byType(ConfirmActionDialog), findsOneWidget);
    await tester.tap(find.text('Finalize & close'));
    await tester.pumpAndSettle();
    expect(find.byType(ConfirmActionDialog), findsOneWidget);
    await tester.tap(find.text('Finalize & close'));
    await tester.pumpAndSettle();

    final keys = verify(
      () => settlements.finalize(
        settlementId: settlementId,
        key: captureAny(named: 'key'),
      ),
    ).captured;
    expect(keys, [IdempotencyKey('key-1'), IdempotencyKey('key-1')]);
    expect(find.byType(ConfirmActionDialog), findsNothing);
    expect(
      find.text('Settlement finalized. The project is closed.'),
      findsOneWidget,
    );
  });

  testWidgets('a Viewer cannot finalize', (tester) async {
    await pump(
      tester,
      location: '/money/settlement/$settlementId',
      role: UserRole.viewer,
    );

    await tester.tap(find.text('Finalize & close project').first);
    await tester.pumpAndSettle();

    expect(find.byType(ConfirmActionDialog), findsNothing);
  });

  testWidgets('downloads the certificate of a finalized settlement', (
    tester,
  ) async {
    when(
      () => settlements.get(settlementId),
    ).thenAnswer((_) async => Right<Failure, Settlement>(sampleFinalized()));
    when(
      () => certificates.saveCertificate(
        settlementId: settlementId,
        fallbackFileName: 'ST-2026-0004.pdf',
      ),
    ).thenAnswer(
      (_) async => Right<Failure, Uri?>(Uri.parse('file:///ST-2026-0004.pdf')),
    );
    await pump(tester, location: '/money/settlement/$settlementId');

    await tester.tap(find.text('Download certificate').first);
    await tester.pumpAndSettle();

    expect(find.text('Certificate saved.'), findsOneWidget);
    verify(
      () => certificates.saveCertificate(
        settlementId: settlementId,
        fallbackFileName: 'ST-2026-0004.pdf',
      ),
    ).called(1);
  });

  testWidgets('shows the server message when the certificate fails', (
    tester,
  ) async {
    when(
      () => settlements.get(settlementId),
    ).thenAnswer((_) async => Right<Failure, Settlement>(sampleFinalized()));
    when(
      () => certificates.saveCertificate(
        settlementId: any(named: 'settlementId'),
        fallbackFileName: any(named: 'fallbackFileName'),
      ),
    ).thenAnswer(
      (_) async => const Left<Failure, Uri?>(
        Failure.invalidState(
          message:
              'The certificate is generated when the settlement is finalized.',
        ),
      ),
    );
    await pump(tester, location: '/money/settlement/$settlementId');

    await tester.tap(find.text('Download certificate').first);
    await tester.pumpAndSettle();

    expect(
      find.textContaining('The certificate is generated'),
      findsOneWidget,
    );
  });

  testWidgets('a Viewer cannot download the certificate', (tester) async {
    when(
      () => settlements.get(settlementId),
    ).thenAnswer((_) async => Right<Failure, Settlement>(sampleFinalized()));
    await pump(
      tester,
      location: '/money/settlement/$settlementId',
      role: UserRole.viewer,
    );

    await tester.tap(find.text('Download certificate').first);
    await tester.pumpAndSettle();

    verifyNever(
      () => certificates.saveCertificate(
        settlementId: any(named: 'settlementId'),
        fallbackFileName: any(named: 'fallbackFileName'),
      ),
    );
  });

  testWidgets('on web, certificate download announces download started', (
    tester,
  ) async {
    when(
      () => settlements.get(settlementId),
    ).thenAnswer((_) async => Right<Failure, Settlement>(sampleFinalized()));
    when(
      () => certificates.saveCertificate(
        settlementId: settlementId,
        fallbackFileName: 'ST-2026-0004.pdf',
      ),
    ).thenAnswer((_) async => const Right<Failure, Uri?>(null));
    await pump(
      tester,
      location: '/money/settlement/$settlementId',
      isWeb: true,
    );

    await tester.tap(find.text('Download certificate').first);
    await tester.pumpAndSettle();

    expect(find.text('Certificate download started.'), findsOneWidget);
  });
}
