import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/project_mutations.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/projects_providers.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/projects_queries.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/projects_fixtures.dart';
import '../../helpers/projects_mocks.dart';

void main() {
  late MockProjectsRepository projects;
  late MockProjectAccessRepository access;
  late ProviderContainer container;

  setUpAll(() {
    registerFallbackValue(const ProjectListQuery());
    registerFallbackValue(sampleDraft());
  });

  setUp(() {
    projects = MockProjectsRepository();
    access = MockProjectAccessRepository();
    container = ProviderContainer.test(
      overrides: [
        projectsRepositoryProvider.overrideWithValue(projects),
        projectAccessRepositoryProvider.overrideWithValue(access),
      ],
    );
  });

  group('ProjectFormController', () {
    test('starts idle', () {
      expect(
        container.read(projectFormControllerProvider),
        const AsyncData<Project?>(null),
      );
    });

    test('create goes loading then data and refreshes the list', () async {
      var listCalls = 0;
      when(() => projects.listProjects(any())).thenAnswer((_) async {
        listCalls++;
        return Right(onePage([sampleProject()]));
      });
      container.listen(
        projectsListProvider(const ProjectListQuery()),
        (_, _) {},
      );
      await container.read(
        projectsListProvider(const ProjectListQuery()).future,
      );
      when(
        () => projects.createProject(
          clientId: clientId,
          draft: any(named: 'draft'),
        ),
      ).thenAnswer((_) async => Right(sampleProject()));
      final states = <AsyncValue<Project?>>[];
      container.listen(
        projectFormControllerProvider,
        (_, next) => states.add(next),
      );

      await container
          .read(projectFormControllerProvider.notifier)
          .create(clientId: clientId, draft: sampleDraft());
      await container.read(
        projectsListProvider(const ProjectListQuery()).future,
      );

      expect(states.first.isLoading, isTrue);
      expect(states.last.value, sampleProject());
      expect(listCalls, 2);
    });

    test('update goes loading then error and keeps the failure', () async {
      const failure = Failure.invalidState(
        message: 'Project is closed.',
        code: 'PROJECT_CLOSED',
      );
      when(
        () => projects.updateProject(
          projectId: projectId,
          draft: any(named: 'draft'),
        ),
      ).thenAnswer((_) async => const Left(failure));
      final states = <AsyncValue<Project?>>[];
      container.listen(
        projectFormControllerProvider,
        (_, next) => states.add(next),
      );

      await container
          .read(projectFormControllerProvider.notifier)
          .update(projectId: projectId, draft: sampleDraft());

      expect(states.first.isLoading, isTrue);
      expect(states.last.error, failure);
    });

    test('update success re-fetches the project detail', () async {
      var detailCalls = 0;
      when(() => projects.getProject(projectId)).thenAnswer((_) async {
        detailCalls++;
        return Right<Failure, ProjectDetail>(sampleDetail());
      });
      when(() => projects.listProjects(any())).thenAnswer(
        (_) async => Right(onePage([sampleProject()])),
      );
      container.listen(projectDetailProvider(projectId), (_, _) {});
      await container.read(projectDetailProvider(projectId).future);
      when(
        () => projects.updateProject(
          projectId: projectId,
          draft: any(named: 'draft'),
        ),
      ).thenAnswer((_) async => Right(sampleProject()));

      await container
          .read(projectFormControllerProvider.notifier)
          .update(projectId: projectId, draft: sampleDraft());
      await container.read(projectDetailProvider(projectId).future);

      expect(detailCalls, 2);
    });
  });

  group('ReopenProjectController', () {
    test('reports the reopened project', () async {
      when(
        () => projects.reopenProject(projectId: projectId, reason: 'Client'),
      ).thenAnswer((_) async => Right(sampleProject()));

      await container
          .read(reopenProjectControllerProvider.notifier)
          .reopen(projectId: projectId, reason: 'Client');

      expect(container.read(reopenProjectControllerProvider).value, isNotNull);
    });

    test('reports a forbidden failure', () async {
      const failure = Failure.forbidden(message: 'Owner only.');
      when(
        () => projects.reopenProject(projectId: projectId, reason: 'x'),
      ).thenAnswer((_) async => const Left(failure));

      await container
          .read(reopenProjectControllerProvider.notifier)
          .reopen(projectId: projectId, reason: 'x');

      expect(container.read(reopenProjectControllerProvider).error, failure);
    });
  });

  group('Assign and unassign controllers', () {
    test('assign reports the new assignment', () async {
      when(
        () => access.assignMember(projectId: projectId, userId: 'user-sup'),
      ).thenAnswer(
        (_) async => Right<Failure, ProjectAssignment>(sampleAssignment()),
      );

      await container
          .read(assignMemberControllerProvider.notifier)
          .assign(projectId: projectId, userId: 'user-sup');

      expect(
        container.read(assignMemberControllerProvider).value,
        sampleAssignment(),
      );
    });

    test('assign reports a duplicate as a failure', () async {
      const failure = Failure.conflict(
        message: 'Already assigned.',
        code: 'DUPLICATE_RECORD',
      );
      when(
        () => access.assignMember(projectId: projectId, userId: 'user-sup'),
      ).thenAnswer((_) async => const Left(failure));

      await container
          .read(assignMemberControllerProvider.notifier)
          .assign(projectId: projectId, userId: 'user-sup');

      expect(container.read(assignMemberControllerProvider).error, failure);
    });

    test('unassign reports the removed user id', () async {
      when(
        () => access.unassignMember(projectId: projectId, userId: 'user-sup'),
      ).thenAnswer((_) async => const Right(unit));

      await container
          .read(unassignMemberControllerProvider.notifier)
          .unassign(projectId: projectId, userId: 'user-sup');

      expect(
        container.read(unassignMemberControllerProvider).value,
        'user-sup',
      );
    });
  });

  group('projectStatusCounts', () {
    test('reads server totals per status', () async {
      when(() => projects.listProjects(any())).thenAnswer((invocation) async {
        final query = invocation.positionalArguments.single as ProjectListQuery;
        final count = switch (query.status) {
          ProjectStatus.active => 18,
          ProjectStatus.planned => 4,
          _ => 2,
        };
        return Right(
          onePage([sampleProject()]).copyWith(totalCount: count),
        );
      });

      final counts = await container.read(projectStatusCountsProvider.future);

      expect([counts.active, counts.planned, counts.onHold], [18, 4, 2]);
    });

    test('surfaces the failure as the provider error', () async {
      const failure = Failure.network();
      when(
        () => projects.listProjects(any()),
      ).thenAnswer((_) async => const Left(failure));

      await expectLater(
        container.read(projectStatusCountsProvider.future),
        throwsA(isA<NetworkFailure>()),
      );
    });
  });

  group('clientOptions', () {
    test('drops archived clients', () async {
      when(() => projects.listClientOptions()).thenAnswer(
        (_) async => Right(
          onePage([
            sampleClientOption,
            const ClientOption(id: 'c2', name: 'Old', isArchived: true),
          ]),
        ),
      );

      final options = await container.read(clientOptionsProvider.future);

      expect(options, [sampleClientOption]);
    });
  });
}
