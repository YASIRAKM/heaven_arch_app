import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client_removal.dart';
import 'package:heavens_architecture/features/clients/presentation/models/clients_list_args.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/client_editor_controller.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/client_profile_controller.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/clients_list_controller.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/clients_providers.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/create_client_project_controller.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/projects_module_link.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/remove_client_controller.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/projects_providers.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/projects_queries.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/clients_fixtures.dart';
import '../../helpers/clients_mocks.dart';

/// The owned-projects read the profile makes for client `c1`.
const ownedQuery = ProjectListQuery(clientId: 'c1');

void main() {
  late MockClientsRepository repository;
  late MockProjectsRepository projects;
  late ProviderContainer c;

  setUpAll(registerClientsFallbacks);

  setUp(() {
    repository = MockClientsRepository();
    when(() => repository.getClients(any())).thenAnswer(
      (_) async => Right<Failure, Paged<Client>>(pageOf([sampleClient()])),
    );
    when(
      () => repository.getClient(any()),
    ).thenAnswer((_) async => Right<Failure, Client>(sampleClient()));
    projects = MockProjectsRepository();
    when(() => projects.listProjects(any())).thenAnswer(
      (_) async => Right<Failure, Paged<Project>>(pageOf(const [])),
    );
    c = ProviderContainer.test(
      overrides: [
        clientsRepositoryProvider.overrideWithValue(repository),
        projectsRepositoryProvider.overrideWithValue(projects),
        clientsProjectsRepositoryProvider.overrideWithValue(projects),
      ],
    );
  });

  void keepAlive(ProviderListenable<Object?> provider) {
    final sub = c.listen(provider, (_, _) {});
    addTearDown(sub.close);
  }

  /// Loads the list and profile once, so a later call proves invalidation.
  Future<void> loadScreens() async {
    keepAlive(clientsListControllerProvider(const ClientsListArgs()));
    keepAlive(activeClientCountControllerProvider);
    keepAlive(clientProfileControllerProvider('c1'));
    keepAlive(clientProjectsControllerProvider('c1'));
    await c.read(clientsListControllerProvider(const ClientsListArgs()).future);
    await c.read(activeClientCountControllerProvider.future);
    await c.read(clientProfileControllerProvider('c1').future);
    await c.read(clientProjectsControllerProvider('c1').future);
    clearInteractions(repository);
    clearInteractions(projects);
  }

  Future<void> settle() async {
    await c.read(clientsListControllerProvider(const ClientsListArgs()).future);
    await c.read(activeClientCountControllerProvider.future);
    await c.read(clientProfileControllerProvider('c1').future);
    await c.read(clientProjectsControllerProvider('c1').future);
  }

  /// Lets the Projects module's mounted reads finish; the detail is stubbed
  /// to fail, so its error is expected and ignored.
  Future<void> settleProjectsModule() async {
    await c.read(clientOptionsProvider.future);
    await c.read(projectsListProvider(const ProjectListQuery()).future);
    await c
        .read(projectDetailProvider('p1').future)
        .then<void>((_) {}, onError: (_) {});
  }

  group('ClientEditorController', () {
    test('starts idle', () {
      keepAlive(clientEditorControllerProvider);

      expect(
        c.read(clientEditorControllerProvider),
        const AsyncData<Client?>(null),
      );
    });

    test(
      'creates, reports the client and refreshes the list and count',
      () async {
        final created = sampleClient(id: 'new');
        when(
          () => repository.createClient(sampleInput),
        ).thenAnswer((_) async => Right<Failure, Client>(created));
        await loadScreens();
        keepAlive(clientEditorControllerProvider);

        final saving = c
            .read(clientEditorControllerProvider.notifier)
            .save(sampleInput);
        expect(c.read(clientEditorControllerProvider).isLoading, isTrue);
        await saving;
        await settle();

        expect(c.read(clientEditorControllerProvider).value, created);
        verify(() => repository.getClients(any())).called(2);
        verifyNever(() => repository.getClient(any()));
      },
    );

    test('updates and refreshes the profile', () async {
      when(
        () => repository.updateClient('c1', sampleInput),
      ).thenAnswer((_) async => Right<Failure, Client>(sampleClient()));
      await loadScreens();
      keepAlive(clientEditorControllerProvider);

      await c
          .read(clientEditorControllerProvider.notifier)
          .save(sampleInput, clientId: 'c1');
      await settle();

      verify(() => repository.updateClient('c1', sampleInput)).called(1);
      verify(() => repository.getClient('c1')).called(1);
    });

    test('reports a failure and refreshes nothing', () async {
      const failure = Failure.validation(
        message: 'One or more fields are invalid.',
        fields: {
          'name': ['Required'],
        },
      );
      when(
        () => repository.createClient(sampleInput),
      ).thenAnswer((_) async => const Left(failure));
      await loadScreens();
      keepAlive(clientEditorControllerProvider);

      await c.read(clientEditorControllerProvider.notifier).save(sampleInput);

      expect(c.read(clientEditorControllerProvider).error, failure);
      verifyNever(() => repository.getClients(any()));
    });
  });

  group('RemoveClientController', () {
    test('reports archived and refreshes list, profile and projects', () async {
      when(() => repository.removeClient('c1')).thenAnswer(
        (_) async =>
            const Right<Failure, ClientRemoval>(ClientRemoval.archived),
      );
      await loadScreens();
      keepAlive(removeClientControllerProvider);

      await c.read(removeClientControllerProvider.notifier).remove('c1');
      await settle();

      expect(
        c.read(removeClientControllerProvider).value,
        ClientRemoval.archived,
      );
      verify(() => repository.getClient('c1')).called(1);
      verify(() => projects.listProjects(ownedQuery)).called(1);
    });

    test('reports deleted and does not refetch the gone profile', () async {
      when(() => repository.removeClient('c1')).thenAnswer(
        (_) async => const Right<Failure, ClientRemoval>(ClientRemoval.deleted),
      );
      await loadScreens();
      keepAlive(removeClientControllerProvider);

      await c.read(removeClientControllerProvider.notifier).remove('c1');
      await settle();

      expect(
        c.read(removeClientControllerProvider).value,
        ClientRemoval.deleted,
      );
      // The directory and the active count both refetch.
      verify(() => repository.getClients(any())).called(2);
      verifyNever(() => repository.getClient('c1'));
      verifyNever(() => projects.listProjects(any()));
    });

    test('reports a failure', () async {
      const failure = Failure.forbidden(message: 'Forbidden.');
      when(
        () => repository.removeClient('c1'),
      ).thenAnswer((_) async => const Left(failure));
      keepAlive(removeClientControllerProvider);

      await c.read(removeClientControllerProvider.notifier).remove('c1');

      expect(c.read(removeClientControllerProvider).error, failure);
    });
  });

  group('client changes refresh the Projects module', () {
    const detailFailure = Failure.notFound(message: 'Not found.');

    /// Mounts the Projects owner picker, list and a project detail the way
    /// the shell keeps them, and clears the first fetches.
    Future<void> loadProjectsModule() async {
      when(
        () => projects.listClientOptions(search: any(named: 'search')),
      ).thenAnswer(
        (_) async => Right<Failure, Paged<ClientOption>>(
          pageOf(const [
            ClientOption(id: 'c1', name: 'Asha Menon', isArchived: false),
          ]),
        ),
      );
      when(
        () => projects.getProject('p1'),
      ).thenAnswer((_) async => const Left(detailFailure));
      keepAlive(clientOptionsProvider);
      keepAlive(projectsListProvider(const ProjectListQuery()));
      keepAlive(projectDetailProvider('p1'));
      await settleProjectsModule();
      clearInteractions(projects);
    }

    test('a created client appears in the owner picker', () async {
      when(
        () => repository.createClient(sampleInput),
      ).thenAnswer((_) async => Right<Failure, Client>(sampleClient()));
      await loadProjectsModule();
      keepAlive(clientEditorControllerProvider);

      await c.read(clientEditorControllerProvider.notifier).save(sampleInput);
      await settleProjectsModule();

      verify(
        () => projects.listClientOptions(search: any(named: 'search')),
      ).called(1);
      // Project rows carry the owner's name only; a new client changes none.
      verifyNever(() => projects.listProjects(any()));
      verifyNever(() => projects.getProject(any()));
    });

    test(
      'a renamed client refreshes the picker, project rows and detail',
      () async {
        when(
          () => repository.updateClient('c1', sampleInput),
        ).thenAnswer((_) async => Right<Failure, Client>(sampleClient()));
        await loadProjectsModule();
        keepAlive(clientEditorControllerProvider);

        await c
            .read(clientEditorControllerProvider.notifier)
            .save(sampleInput, clientId: 'c1');
        await settleProjectsModule();

        verify(
          () => projects.listClientOptions(search: any(named: 'search')),
        ).called(1);
        verify(
          () => projects.listProjects(const ProjectListQuery()),
        ).called(1);
        verify(() => projects.getProject('p1')).called(1);
      },
    );

    test('an archived client leaves the owner picker', () async {
      when(() => repository.removeClient('c1')).thenAnswer(
        (_) async =>
            const Right<Failure, ClientRemoval>(ClientRemoval.archived),
      );
      await loadProjectsModule();
      keepAlive(removeClientControllerProvider);

      await c.read(removeClientControllerProvider.notifier).remove('c1');
      await settleProjectsModule();

      verify(
        () => projects.listClientOptions(search: any(named: 'search')),
      ).called(1);
      verifyNever(() => projects.getProject(any()));
    });

    test('a failed save leaves the Projects module alone', () async {
      when(() => repository.createClient(sampleInput)).thenAnswer(
        (_) async => const Left(Failure.forbidden(message: 'Forbidden.')),
      );
      await loadProjectsModule();
      keepAlive(clientEditorControllerProvider);

      await c.read(clientEditorControllerProvider.notifier).save(sampleInput);
      await settleProjectsModule();

      verifyNever(
        () => projects.listClientOptions(search: any(named: 'search')),
      );
      verifyNever(() => projects.listProjects(any()));
      verifyNever(() => projects.getProject(any()));
    });
  });

  group('CreateClientProjectController', () {
    test(
      'creates through the Projects use case and refreshes both modules',
      () async {
        final project = sampleProject();
        when(
          () =>
              projects.createProject(clientId: 'c1', draft: sampleProjectDraft),
        ).thenAnswer((_) async => Right<Failure, Project>(project));
        // The Projects module's list and counts stay mounted in the shell.
        keepAlive(projectsListProvider(const ProjectListQuery()));
        keepAlive(projectStatusCountsProvider);
        await c.read(projectsListProvider(const ProjectListQuery()).future);
        await c.read(projectStatusCountsProvider.future);
        await loadScreens();
        keepAlive(createClientProjectControllerProvider);

        await c
            .read(createClientProjectControllerProvider.notifier)
            .create('c1', sampleProjectDraft);
        await settle();
        await c.read(projectsListProvider(const ProjectListQuery()).future);
        await c.read(projectStatusCountsProvider.future);

        expect(c.read(createClientProjectControllerProvider).value, project);
        // Clients side: owned projects, profile (projectCount) and directory.
        verify(() => projects.listProjects(ownedQuery)).called(1);
        verify(() => repository.getClient('c1')).called(1);
        // The directory refetches (Projects column); the active-client count
        // does not depend on projects and is left alone.
        verify(() => repository.getClients(any())).called(1);
        // Projects side: the list and the status counts.
        verify(
          () => projects.listProjects(const ProjectListQuery()),
        ).called(1);
        verify(
          () => projects.listProjects(
            const ProjectListQuery(pageSize: 1, status: ProjectStatus.active),
          ),
        ).called(1);
      },
    );

    test('reports invalid state for an archived client', () async {
      const failure = Failure.invalidState(
        message: 'Projects cannot be added to an archived client.',
        code: 'INVALID_STATE',
      );
      when(
        () => projects.createProject(clientId: 'c1', draft: sampleProjectDraft),
      ).thenAnswer((_) async => const Left(failure));
      keepAlive(createClientProjectControllerProvider);

      await c
          .read(createClientProjectControllerProvider.notifier)
          .create('c1', sampleProjectDraft);

      expect(c.read(createClientProjectControllerProvider).error, failure);
      verifyNever(() => projects.listProjects(any()));
    });
  });
}
