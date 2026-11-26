import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client_input.dart';
import 'package:heavens_architecture/features/clients/domain/entities/clients_query.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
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
    when(() => repository.getClients(any())).thenAnswer(
      (_) async => Right<Failure, Paged<Client>>(
        pageOf([
          sampleClient(),
          sampleClient(id: 'c2', name: 'Cedar Grove Living'),
        ]),
      ),
    );
    when(
      () => repository.getClient(any()),
    ).thenAnswer((_) async => Right<Failure, Client>(sampleClient()));
    projects = MockProjectsRepository();
    when(() => projects.listProjects(any())).thenAnswer(
      (_) async => Right<Failure, Paged<Project>>(pageOf(const [])),
    );
  });

  Finder inDialog(Finder matching) =>
      find.descendant(of: find.byType(RecordFormDialog), matching: matching);

  for (final size in const [Size(400, 900), Size(1280, 900)]) {
    testWidgets('shows the directory at ${size.width.toInt()} wide', (
      tester,
    ) async {
      await pumpClientsRoutes(
        tester,
        location: '/clients',
        repository: repository,
        projects: projects,
        size: size,
      );

      expect(find.text('Client directory'), findsOneWidget);
      expect(find.text('Northstar Homes'), findsWidgets);
      expect(find.text('Cedar Grove Living'), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('reads filter, search and page from the URL', (tester) async {
    await pumpClientsRoutes(
      tester,
      location: '/clients?view=all&q=north&page=2',
      repository: repository,
      projects: projects,
    );

    final queries = verify(
      () => repository.getClients(captureAny()),
    ).captured.cast<ClientsQuery>();
    final list = queries.firstWhere((q) => q.page.pageSize != 1);
    expect(list.includeArchived, isTrue);
    expect(list.page.search, 'north');
    expect(list.page.page, 2);
  });

  testWidgets('choosing "All clients" puts the filter in the URL', (
    tester,
  ) async {
    final router = await pumpClientsRoutes(
      tester,
      location: '/clients',
      repository: repository,
      projects: projects,
    );

    await tester.tap(find.text('All clients'));
    await tester.pumpAndSettle();

    expect(locationOf(router), '/clients?view=all');
  });

  testWidgets('search is debounced into the URL', (tester) async {
    final router = await pumpClientsRoutes(
      tester,
      location: '/clients',
      repository: repository,
      projects: projects,
    );

    await tester.enterText(find.byType(TextField).first, 'cedar');
    await tester.pump(const Duration(milliseconds: 100));
    expect(locationOf(router), '/clients');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    expect(locationOf(router), '/clients?q=cedar');
  });

  testWidgets('opening a row goes to the client profile', (tester) async {
    final router = await pumpClientsRoutes(
      tester,
      location: '/clients',
      repository: repository,
      projects: projects,
    );

    await tester.tap(find.text('Open profile').first);
    await tester.pumpAndSettle();

    expect(locationOf(router), '/clients/c1');
  });

  testWidgets('a viewer cannot add clients', (tester) async {
    await pumpClientsRoutes(
      tester,
      location: '/clients',
      repository: repository,
      projects: projects,
      role: UserRole.viewer,
    );

    final button = tester.widget<ButtonStyleButton>(
      find.ancestor(
        of: find.text('Add client'),
        matching: find.bySubtype<ButtonStyleButton>(),
      ),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('adding a client saves it and opens its profile', (
    tester,
  ) async {
    final created = sampleClient(id: 'new', name: 'Bluehaven Developments');
    when(
      () => repository.createClient(any()),
    ).thenAnswer((_) async => Right<Failure, Client>(created));
    final router = await pumpClientsRoutes(
      tester,
      location: '/clients',
      repository: repository,
      projects: projects,
    );

    await tester.tap(find.text('Add client'));
    await tester.pumpAndSettle();
    await tester.enterText(
      inDialog(find.byType(TextFormField)).at(0),
      'Bluehaven Developments',
    );
    await tester.tap(inDialog(find.text('Save client')));
    await tester.pumpAndSettle();

    final input =
        verify(() => repository.createClient(captureAny())).captured.single
            as ClientInput;
    expect(input.name, 'Bluehaven Developments');
    expect(input.email, isNull);
    expect(find.byType(RecordFormDialog), findsNothing);
    expect(locationOf(router), '/clients/new');
    expect(find.text('Bluehaven Developments added'), findsOneWidget);
  });

  testWidgets('a server field error stays on the form with the input', (
    tester,
  ) async {
    when(() => repository.createClient(any())).thenAnswer(
      (_) async => const Left(
        Failure.validation(
          message: 'One or more fields are invalid.',
          fields: {
            'email': ["'Email' is not a valid email address."],
          },
        ),
      ),
    );
    await pumpClientsRoutes(
      tester,
      location: '/clients',
      repository: repository,
      projects: projects,
    );

    await tester.tap(find.text('Add client'));
    await tester.pumpAndSettle();
    await tester.enterText(
      inDialog(find.byType(TextFormField)).at(0),
      'Bluehaven Developments',
    );
    await tester.tap(inDialog(find.text('Save client')));
    await tester.pumpAndSettle();

    expect(find.byType(RecordFormDialog), findsOneWidget);
    expect(
      find.text("'Email' is not a valid email address."),
      findsOneWidget,
    );
    expect(find.text('Bluehaven Developments'), findsWidgets);
  });

  testWidgets('a failed load offers retry', (tester) async {
    when(
      () => repository.getClients(any()),
    ).thenAnswer((_) async => const Left(Failure.network()));
    await pumpClientsRoutes(
      tester,
      location: '/clients',
      repository: repository,
      projects: projects,
    );

    expect(find.text('No internet connection'), findsWidgets);
    expect(find.text('Try again'), findsWidgets);
  });
}
