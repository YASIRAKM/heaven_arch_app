import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/get_project.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/list_projects.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/reopen_project.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';
import 'package:heavens_architecture/features/settlement/presentation/providers/settlement_mutations.dart';
import 'package:heavens_architecture/features/settlement/presentation/providers/settlement_projects_link.dart';
import 'package:heavens_architecture/features/settlement/presentation/providers/settlement_providers.dart';
import 'package:heavens_architecture/features/settlement/presentation/providers/settlement_queries.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/settlement_domain_fixtures.dart';
import '../../helpers/settlement_mocks.dart';

void main() {
  late MockSettlementRepository settlements;
  late MockProjectsRepository projects;
  late ProviderContainer container;
  final key = IdempotencyKey('intent-1');

  setUpAll(() {
    registerFallbackValue(const CreateSettlementDraft());
    registerFallbackValue(key);
  });

  setUp(() {
    settlements = MockSettlementRepository();
    projects = MockProjectsRepository();
    container = ProviderContainer.test(
      overrides: [
        settlementRepositoryProvider.overrideWithValue(settlements),
        settlementProjectsListerProvider.overrideWithValue(
          ListProjects(projects),
        ),
        settlementProjectGetterProvider.overrideWithValue(GetProject(projects)),
        settlementProjectReopenerProvider.overrideWithValue(
          ReopenProject(projects),
        ),
      ],
    );
  });

  group('projectSettlementPreviewProvider', () {
    test('goes loading then data', () async {
      when(
        () => settlements.getPreview(projectId),
      ).thenAnswer((_) async => Right<Failure, Settlement>(samplePreview()));

      final sub = container.listen(
        projectSettlementPreviewProvider(projectId),
        (_, _) {},
      );
      expect(sub.read().isLoading, isTrue);

      expect(
        await container.read(
          projectSettlementPreviewProvider(projectId).future,
        ),
        samplePreview(),
      );
    });

    test('goes loading then error, without retrying', () async {
      const failure = Failure.forbidden(message: 'Forbidden');
      when(
        () => settlements.getPreview(projectId),
      ).thenAnswer((_) async => const Left<Failure, Settlement>(failure));

      final sub = container.listen(
        projectSettlementPreviewProvider(projectId),
        (_, _) {},
      );
      await expectLater(
        container.read(projectSettlementPreviewProvider(projectId).future),
        throwsA(failure),
      );

      expect(sub.read().error, failure);
      verify(() => settlements.getPreview(projectId)).called(1);
    });
  });

  group('StartSettlementController', () {
    test('saves, then reloads the preview and history', () async {
      var historyLoads = 0;
      when(() => settlements.listForProject(projectId)).thenAnswer((_) async {
        historyLoads++;
        return const Right<Failure, List<Settlement>>([]);
      });
      when(
        () => settlements.create(
          projectId: projectId,
          draft: const CreateSettlementDraft(),
        ),
      ).thenAnswer((_) async => Right<Failure, Settlement>(sampleDraft()));
      container.listen(projectSettlementHistoryProvider(projectId), (_, _) {});
      await container.read(projectSettlementHistoryProvider(projectId).future);
      container.listen(startSettlementControllerProvider, (_, _) {});

      await container
          .read(startSettlementControllerProvider.notifier)
          .submit(projectId: projectId, draft: const CreateSettlementDraft());
      await container.read(projectSettlementHistoryProvider(projectId).future);

      expect(
        container.read(startSettlementControllerProvider).value,
        sampleDraft(),
      );
      expect(historyLoads, 2);
    });

    test('reports PROJECT_CLOSED', () async {
      const failure = Failure.invalidState(
        message: 'Closed',
        code: 'PROJECT_CLOSED',
      );
      when(
        () => settlements.create(
          projectId: projectId,
          draft: const CreateSettlementDraft(),
        ),
      ).thenAnswer((_) async => const Left<Failure, Settlement>(failure));
      container.listen(startSettlementControllerProvider, (_, _) {});

      await container
          .read(startSettlementControllerProvider.notifier)
          .submit(projectId: projectId, draft: const CreateSettlementDraft());

      expect(container.read(startSettlementControllerProvider).error, failure);
    });
  });

  group('FinalizeSettlementController', () {
    test('finalizes with the key and reloads the project', () async {
      var projectLoads = 0;
      when(() => projects.getProject(projectId)).thenAnswer((_) async {
        projectLoads++;
        return Right(sampleProjectDetail());
      });
      when(
        () => settlements.finalize(settlementId: settlementId, key: key),
      ).thenAnswer((_) async => Right<Failure, Settlement>(sampleFinalized()));
      container.listen(settlementProjectProvider(projectId), (_, _) {});
      await container.read(settlementProjectProvider(projectId).future);
      container.listen(finalizeSettlementControllerProvider, (_, _) {});

      await container
          .read(finalizeSettlementControllerProvider.notifier)
          .finalize(settlement: sampleDraft(), key: key);
      await container.read(settlementProjectProvider(projectId).future);

      expect(
        container.read(finalizeSettlementControllerProvider).value,
        sampleFinalized(),
      );
      expect(projectLoads, 2);
    });

    test('reports INVALID_STATE', () async {
      const failure = Failure.invalidState(
        message: 'Superseded',
        code: 'INVALID_STATE',
      );
      when(
        () => settlements.finalize(settlementId: settlementId, key: key),
      ).thenAnswer((_) async => const Left<Failure, Settlement>(failure));
      container.listen(finalizeSettlementControllerProvider, (_, _) {});

      await container
          .read(finalizeSettlementControllerProvider.notifier)
          .finalize(settlement: sampleDraft(), key: key);

      expect(
        container.read(finalizeSettlementControllerProvider).error,
        failure,
      );
    });
  });

  test('ReopenSettlementProjectController reopens with the reason', () async {
    when(
      () => projects.reopenProject(projectId: projectId, reason: 'Extra work'),
    ).thenAnswer((_) async => Right<Failure, Project>(sampleProject()));
    container.listen(reopenSettlementProjectControllerProvider, (_, _) {});

    await container
        .read(reopenSettlementProjectControllerProvider.notifier)
        .reopen(projectId: projectId, reason: 'Extra work');

    expect(
      container.read(reopenSettlementProjectControllerProvider).value?.status,
      ProjectStatus.active,
    );
  });
}
