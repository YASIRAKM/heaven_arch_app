import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_ledger.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/projects_fixtures.dart';
import '../../helpers/projects_mocks.dart';
import '../../helpers/projects_router.dart';

void main() {
  late MockProjectsRepository projects;
  late MockProjectWorkspaceRepository workspace;
  late MockProjectAccessRepository access;

  setUpAll(() {
    registerFallbackValue(const ProjectListQuery());
    registerFallbackValue(DateTime.utc(2000));
  });

  setUp(() {
    projects = MockProjectsRepository();
    workspace = MockProjectWorkspaceRepository();
    access = MockProjectAccessRepository();
    when(() => projects.listProjects(any())).thenAnswer(
      (_) async => Right<Failure, Paged<Project>>(onePage([sampleProject()])),
    );
    when(
      () => projects.listClientOptions(search: any(named: 'search')),
    ).thenAnswer(
      (_) async =>
          Right<Failure, Paged<ClientOption>>(onePage([sampleClientOption])),
    );
    // The workspace a row opens.
    when(
      () => projects.getProject(any()),
    ).thenAnswer((_) async => Right<Failure, ProjectDetail>(sampleDetail()));
    when(
      () => workspace.getLedger(
        projectId: any(named: 'projectId'),
        from: any(named: 'from'),
        to: any(named: 'to'),
      ),
    ).thenAnswer((_) async => Right<Failure, ProjectLedger>(sampleLedger()));
    when(() => access.listAssignments(any())).thenAnswer(
      (_) async =>
          Right<Failure, List<ProjectAssignment>>([sampleAssignment()]),
    );
    when(access.listMembers).thenAnswer(
      (_) async => const Right<Failure, List<BusinessMember>>([sampleMember]),
    );
  });

  Future<GoRouter> pump(
    WidgetTester tester, {
    String location = '/projects',
    UserRole? role = UserRole.owner,
    Size size = const Size(1280, 900),
  }) => pumpProjectsRoutes(
    tester,
    location: location,
    projects: projects,
    workspace: workspace,
    access: access,
    role: role,
    size: size,
  );

  for (final size in const [Size(400, 900), Size(1280, 900)]) {
    testWidgets('shows the project directory at ${size.width.toInt()} wide', (
      tester,
    ) async {
      await pump(tester, size: size);

      expect(find.text('Project directory'), findsOneWidget);
      expect(find.text('Greenfield Residence'), findsWidgets);
      expect(find.text('Active projects'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('reads status, search and page from the URL', (tester) async {
    await pump(tester, location: '/projects?status=onHold&search=green&page=2');

    final queries = verify(
      () => projects.listProjects(captureAny()),
    ).captured.cast<ProjectListQuery>();
    final list = queries.firstWhere((q) => q.pageSize != 1);
    expect(list.status, ProjectStatus.onHold);
    expect(list.search, 'green');
    expect(list.page, 2);
  });

  testWidgets('a viewer never loads the client lookup', (tester) async {
    await pump(tester, role: UserRole.viewer);

    verifyNever(() => projects.listClientOptions(search: any(named: 'search')));
    expect(find.text('Greenfield Residence'), findsWidgets);
  });

  testWidgets('shows the failure with a retry when the list fails', (
    tester,
  ) async {
    when(() => projects.listProjects(any())).thenAnswer(
      (_) async => const Left<Failure, Paged<Project>>(Failure.network()),
    );

    await pump(tester);

    expect(find.text('No internet connection'), findsWidgets);
  });

  testWidgets('opening a row goes to its workspace', (tester) async {
    final router = await pump(tester);

    await tester.tap(find.text('Open workspace').first);
    await tester.pumpAndSettle();

    expect(locationOf(router), '/projects/$projectId/workspace');
  });

  testWidgets(
    'legacy /projects/workspace/ledger opens unified Projects directory',
    (
      tester,
    ) async {
      final router = await pump(tester, location: '/projects/workspace/ledger');

      expect(locationOf(router), '/projects');
      expect(find.text('Project directory'), findsOneWidget);
      await tester.tap(find.text('Open workspace').first);
      await tester.pumpAndSettle();

      expect(locationOf(router), '/projects/$projectId/workspace');
    },
  );

  testWidgets('clear client filter chip clears clientId from URL', (
    tester,
  ) async {
    final router = await pump(tester, location: '/projects?clientId=c-1');

    expect(find.text('Clear client filter'), findsOneWidget);
    await tester.tap(find.text('Clear client filter'));
    await tester.pumpAndSettle();

    expect(locationOf(router), '/projects');
  });
}
