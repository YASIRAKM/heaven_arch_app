import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client_removal.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/shared/widgets/module/form/confirm_action_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/clients_fixtures.dart';
import '../../helpers/clients_mocks.dart';
import '../../helpers/clients_router.dart';

void main() {
  late MockClientsRepository repository;
  late MockProjectsRepository projects;

  setUpAll(registerClientsFallbacks);

  setUp(() {
    repository = MockClientsRepository();
    when(
      () => repository.getClient('c1'),
    ).thenAnswer((_) async => Right<Failure, Client>(sampleClient()));
    projects = MockProjectsRepository();
    when(() => projects.listProjects(any())).thenAnswer(
      (_) async => Right<Failure, Paged<Project>>(pageOf([sampleProject()])),
    );
    when(() => repository.getClients(any())).thenAnswer(
      (_) async => Right<Failure, Paged<Client>>(pageOf([sampleClient()])),
    );
  });

  ButtonStyleButton buttonLabelled(WidgetTester tester, String label) =>
      tester.widget<ButtonStyleButton>(
        find
            .ancestor(
              of: find.text(label),
              matching: find.bySubtype<ButtonStyleButton>(),
            )
            .first,
      );

  for (final size in const [Size(400, 900), Size(1280, 900)]) {
    testWidgets('deep link shows the profile at ${size.width.toInt()} wide', (
      tester,
    ) async {
      await pumpClientsRoutes(
        tester,
        location: '/clients/c1',
        repository: repository,
        projects: projects,
        size: size,
      );

      expect(find.text('Northstar Homes'), findsWidgets);
      expect(find.text('Contact & notes'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Greenfield Residence'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Greenfield Residence'), findsOneWidget);
      expect(tester.takeException(), isNull);
      verify(() => repository.getClient('c1')).called(1);
    });
  }

  testWidgets('an unknown id shows not found with a way back', (tester) async {
    when(() => repository.getClient('missing')).thenAnswer(
      (_) async => const Left(Failure.notFound(message: 'Client not found.')),
    );
    final router = await pumpClientsRoutes(
      tester,
      location: '/clients/missing',
      repository: repository,
      projects: projects,
    );

    expect(find.text("Not found, or you don't have access."), findsOneWidget);
    await tester.tap(find.text('Back to clients'));
    await tester.pumpAndSettle();

    expect(locationOf(router), '/clients');
  });

  testWidgets('opening an owned project hands off with a way back', (
    tester,
  ) async {
    final router = await pumpClientsRoutes(
      tester,
      location: '/clients/c1',
      repository: repository,
      projects: projects,
    );

    await tester.scrollUntilVisible(
      find.text('Greenfield Residence'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Greenfield Residence'));
    await tester.pumpAndSettle();

    expect(locationOf(router), startsWith('/projects/p1/workspace?'));
    expect(find.textContaining('back to /clients/c1'), findsOneWidget);
  });

  testWidgets('a viewer sees write actions disabled', (tester) async {
    await pumpClientsRoutes(
      tester,
      location: '/clients/c1',
      repository: repository,
      projects: projects,
      role: UserRole.viewer,
    );

    expect(buttonLabelled(tester, 'Edit client').onPressed, isNull);
    expect(buttonLabelled(tester, 'Archive client').onPressed, isNull);
    expect(buttonLabelled(tester, 'Add project').onPressed, isNull);
  });

  testWidgets('an archived client cannot start projects', (tester) async {
    when(() => repository.getClient('c1')).thenAnswer(
      (_) async => Right<Failure, Client>(sampleClient(isArchived: true)),
    );
    await pumpClientsRoutes(
      tester,
      location: '/clients/c1',
      repository: repository,
      projects: projects,
    );

    expect(find.text('Archived'), findsWidgets);
    expect(buttonLabelled(tester, 'Add project').onPressed, isNull);
    expect(buttonLabelled(tester, 'Edit client').onPressed, isNull);
  });

  testWidgets('Add project uses the Projects form with the owner locked', (
    tester,
  ) async {
    when(
      () => projects.createProject(
        clientId: 'c1',
        draft: any(named: 'draft'),
      ),
    ).thenAnswer(
      (_) async => Right<Failure, Project>(
        sampleProject(id: 'p2', name: 'Garden Villa'),
      ),
    );
    await pumpClientsRoutes(
      tester,
      location: '/clients/c1',
      repository: repository,
      projects: projects,
    );

    await tester.tap(find.text('Add project').first);
    await tester.pumpAndSettle();
    final dialog = find.byType(RecordFormDialog);
    Finder inDialog(Finder f) => find.descendant(of: dialog, matching: f);
    // The owner is the profile's client and is read only.
    final owner = tester.widget<TextField>(
      inDialog(find.byType(TextField)).first,
    );
    expect(owner.controller?.text, 'Northstar Homes');
    expect(owner.readOnly, isTrue);

    await tester.enterText(
      inDialog(find.byType(TextFormField)).at(1),
      'Garden Villa',
    );
    await tester.tap(
      inDialog(find.byType(DropdownButtonFormField<Object?>)).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Renovation').last);
    await tester.pumpAndSettle();
    await tester.ensureVisible(inDialog(find.text('Create project')));
    await tester.tap(inDialog(find.text('Create project')));
    await tester.pumpAndSettle();

    final draft =
        verify(
              () => projects.createProject(
                clientId: 'c1',
                draft: captureAny(named: 'draft'),
              ),
            ).captured.single
            as ProjectDraft;
    expect(draft.name, 'Garden Villa');
    expect(draft.category, ProjectCategory.renovation);
    expect(draft.status, ProjectStatus.active);
    expect(dialog, findsNothing);
    expect(find.text('Project Garden Villa created'), findsOneWidget);
  });

  testWidgets('archiving confirms, calls the API and reports the result', (
    tester,
  ) async {
    when(() => repository.removeClient('c1')).thenAnswer(
      (_) async => const Right<Failure, ClientRemoval>(ClientRemoval.archived),
    );
    await pumpClientsRoutes(
      tester,
      location: '/clients/c1',
      repository: repository,
      projects: projects,
    );

    await tester.tap(find.text('Archive client').first);
    await tester.pumpAndSettle();
    expect(find.text('Archive Northstar Homes?'), findsOneWidget);
    await tester.tap(
      find.descendant(
        of: find.byType(ConfirmActionDialog),
        matching: find.text('Archive client'),
      ),
    );
    await tester.pumpAndSettle();

    verify(() => repository.removeClient('c1')).called(1);
    expect(find.byType(ConfirmActionDialog), findsNothing);
    expect(find.text('Northstar Homes archived'), findsOneWidget);
  });

  testWidgets('deleting a client without history returns to the list', (
    tester,
  ) async {
    when(() => repository.removeClient('c1')).thenAnswer(
      (_) async => const Right<Failure, ClientRemoval>(ClientRemoval.deleted),
    );
    final router = await pumpClientsRoutes(
      tester,
      location: '/clients/c1',
      repository: repository,
      projects: projects,
    );

    await tester.tap(find.text('Archive client').first);
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(ConfirmActionDialog),
        matching: find.text('Archive client'),
      ),
    );
    await tester.pumpAndSettle();

    expect(locationOf(router), '/clients');
  });

  testWidgets('a failed archive stays in the dialog with the message', (
    tester,
  ) async {
    when(() => repository.removeClient('c1')).thenAnswer(
      (_) async => const Left(
        Failure.invalidState(
          message: 'An archived client cannot be edited.',
          code: 'INVALID_STATE',
        ),
      ),
    );
    await pumpClientsRoutes(
      tester,
      location: '/clients/c1',
      repository: repository,
      projects: projects,
    );

    await tester.tap(find.text('Archive client').first);
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(ConfirmActionDialog),
        matching: find.text('Archive client'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(ConfirmActionDialog), findsOneWidget);
    expect(find.text('An archived client cannot be edited.'), findsOneWidget);
  });
}
