import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/domain/entities/clients_query.dart';
import 'package:heavens_architecture/features/clients/presentation/models/clients_list_args.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/client_permissions.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/client_profile_controller.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/clients_list_controller.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/clients_providers.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/projects_module_link.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/projects_providers.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/clients_fixtures.dart';
import '../../helpers/clients_mocks.dart';

void main() {
  late MockClientsRepository repository;
  late MockProjectsRepository projects;

  setUpAll(registerClientsFallbacks);

  setUp(() {
    repository = MockClientsRepository();
    projects = MockProjectsRepository();
  });

  ProviderContainer container() => ProviderContainer.test(
    overrides: [
      clientsRepositoryProvider.overrideWithValue(repository),
      projectsRepositoryProvider.overrideWithValue(projects),
      clientsProjectsRepositoryProvider.overrideWithValue(projects),
    ],
  );

  // Auto-dispose providers stay alive only while listened to.
  void keepAlive(ProviderContainer c, ProviderListenable<Object?> provider) {
    final sub = c.listen(provider, (_, _) {});
    addTearDown(sub.close);
  }

  group('ClientsListController', () {
    const args = ClientsListArgs(
      filter: ClientListFilter.all,
      search: 'north',
      page: 2,
    );

    test('loads the page the args describe', () async {
      final page = pageOf([sampleClient()]);
      when(
        () => repository.getClients(any()),
      ).thenAnswer((_) async => Right<Failure, Paged<Client>>(page));
      final c = container();
      keepAlive(c, clientsListControllerProvider(args));

      expect(c.read(clientsListControllerProvider(args)).isLoading, isTrue);
      final result = await c.read(clientsListControllerProvider(args).future);

      expect(result, page);
      final query =
          verify(() => repository.getClients(captureAny())).captured.single
              as ClientsQuery;
      expect(query.includeArchived, isTrue);
      expect(query.page.page, 2);
      expect(query.page.search, 'north');
    });

    test('exposes the failure as an error', () async {
      when(
        () => repository.getClients(any()),
      ).thenAnswer((_) async => const Left(Failure.network()));
      final c = container();
      keepAlive(c, clientsListControllerProvider(args));

      await expectLater(
        c.read(clientsListControllerProvider(args).future),
        throwsA(isA<NetworkFailure>()),
      );
      expect(
        c.read(clientsListControllerProvider(args)).error,
        isA<NetworkFailure>(),
      );
    });
  });

  group('ActiveClientCountController', () {
    test('reads totalCount from a one-row page of active clients', () async {
      when(() => repository.getClients(any())).thenAnswer(
        (_) async => Right<Failure, Paged<Client>>(
          Paged(
            items: [sampleClient()],
            page: 1,
            pageSize: 1,
            totalCount: 24,
            totalPages: 24,
          ),
        ),
      );
      final c = container();
      keepAlive(c, activeClientCountControllerProvider);

      final count = await c.read(activeClientCountControllerProvider.future);

      expect(count, 24);
      final query =
          verify(() => repository.getClients(captureAny())).captured.single
              as ClientsQuery;
      expect(query.page.pageSize, 1);
      expect(query.includeArchived, isFalse);
    });

    test('exposes the failure as an error', () async {
      when(() => repository.getClients(any())).thenAnswer(
        (_) async => const Left(Failure.rateLimited(message: 'Slow down.')),
      );
      final c = container();
      keepAlive(c, activeClientCountControllerProvider);

      await expectLater(
        c.read(activeClientCountControllerProvider.future),
        throwsA(isA<RateLimitedFailure>()),
      );
    });
  });

  group('ClientProfileController', () {
    test('loads the client by id', () async {
      final client = sampleClient();
      when(
        () => repository.getClient('c1'),
      ).thenAnswer((_) async => Right<Failure, Client>(client));
      final c = container();
      keepAlive(c, clientProfileControllerProvider('c1'));

      expect(c.read(clientProfileControllerProvider('c1')).isLoading, isTrue);
      expect(
        await c.read(clientProfileControllerProvider('c1').future),
        client,
      );
    });

    test('exposes not found as an error', () async {
      when(() => repository.getClient('c1')).thenAnswer(
        (_) async => const Left(Failure.notFound(message: 'Not found.')),
      );
      final c = container();
      keepAlive(c, clientProfileControllerProvider('c1'));

      await expectLater(
        c.read(clientProfileControllerProvider('c1').future),
        throwsA(isA<NotFoundFailure>()),
      );
    });
  });

  group('ClientProjectsController', () {
    test('loads the first page, then the page that is set', () async {
      when(() => projects.listProjects(any())).thenAnswer(
        (_) async => Right<Failure, Paged<Project>>(
          pageOf([sampleProject()], totalPages: 2),
        ),
      );
      final c = container();
      keepAlive(c, clientProjectsControllerProvider('c1'));

      await c.read(clientProjectsControllerProvider('c1').future);
      c.read(clientProjectsPageProvider('c1').notifier).set(2);
      await c.read(clientProjectsControllerProvider('c1').future);

      // The Projects list filtered by owner, active projects only, as the
      // server's ListForClientAsync does.
      final queries = verify(
        () => projects.listProjects(captureAny()),
      ).captured.cast<ProjectListQuery>();
      expect(queries.map((q) => q.page), [1, 2]);
      expect(queries.every((q) => q.clientId == 'c1'), isTrue);
      expect(queries.every((q) => !q.includeArchived), isTrue);
    });

    test('exposes the failure as an error', () async {
      when(
        () => projects.listProjects(any()),
      ).thenAnswer((_) async => const Left(Failure.network()));
      final c = container();
      keepAlive(c, clientProjectsControllerProvider('c1'));

      await expectLater(
        c.read(clientProjectsControllerProvider('c1').future),
        throwsA(isA<NetworkFailure>()),
      );
    });

    test('page never goes below 1', () {
      final c = container();

      c.read(clientProjectsPageProvider('c1').notifier).set(0);

      expect(c.read(clientProjectsPageProvider('c1')), 1);
    });
  });

  group('permissions', () {
    test('only Owner and Administrator manage clients', () {
      expect(canManageClients(UserRole.owner), isTrue);
      expect(canManageClients(UserRole.administrator), isTrue);
      expect(canManageClients(UserRole.siteSupervisor), isFalse);
      expect(canManageClients(UserRole.viewer), isFalse);
      expect(canManageClients(UserRole.unknown), isFalse);
      expect(canManageClients(null), isFalse);
    });

    test('follows the session role', () {
      final c = container();

      expect(c.read(canManageClientsForSessionProvider), isFalse);
      c.read(currentUserRoleProvider.notifier).update(UserRole.owner);

      expect(c.read(canManageClientsForSessionProvider), isTrue);
    });
  });
}
