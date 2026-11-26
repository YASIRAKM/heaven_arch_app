import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_statement_export.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/project_files_controllers.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/projects_providers.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/projects_queries.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/project_files_fixtures.dart';
import '../../fixtures/projects_fixtures.dart';
import '../../helpers/projects_mocks.dart';

void main() {
  late MockProjectAttachmentsRepository attachments;
  late MockProjectWorkspaceRepository workspace;
  late ProviderContainer container;

  setUpAll(() {
    registerFallbackValue(sampleUpload());
    registerFallbackValue(sampleExportRequest());
  });

  setUp(() {
    attachments = MockProjectAttachmentsRepository();
    workspace = MockProjectWorkspaceRepository();
    container = ProviderContainer.test(
      overrides: [
        projectAttachmentsRepositoryProvider.overrideWithValue(attachments),
        projectWorkspaceRepositoryProvider.overrideWithValue(workspace),
      ],
    );
  });

  group('AddProjectAttachmentsController', () {
    test('starts idle', () {
      expect(
        container.read(addProjectAttachmentsControllerProvider),
        const AsyncData<List<ProjectAttachment>?>(null),
      );
    });

    test('goes loading then data and re-reads the plan list', () async {
      var listCalls = 0;
      when(() => attachments.listAttachments(projectId)).thenAnswer((_) async {
        listCalls++;
        return Right([sampleAttachment()]);
      });
      container.listen(projectAttachmentsProvider(projectId), (_, _) {});
      await container.read(projectAttachmentsProvider(projectId).future);
      when(
        () => attachments.addAttachments(any()),
      ).thenAnswer((_) async => Right([sampleAttachment()]));
      final states = <AsyncValue<List<ProjectAttachment>?>>[];
      container.listen(
        addProjectAttachmentsControllerProvider,
        (_, next) => states.add(next),
      );

      await container
          .read(addProjectAttachmentsControllerProvider.notifier)
          .upload(sampleUpload());
      await container.read(projectAttachmentsProvider(projectId).future);

      expect(states.first, isA<AsyncLoading<List<ProjectAttachment>?>>());
      expect(states.last.value, [sampleAttachment()]);
      expect(listCalls, 2);
    });

    test('goes loading then error and keeps the failure', () async {
      const failure = Failure.businessRule(
        message: 'Unsupported file type.',
        code: 'FILE_UPLOAD_FAILED',
      );
      when(
        () => attachments.addAttachments(any()),
      ).thenAnswer((_) async => const Left(failure));
      final states = <AsyncValue<List<ProjectAttachment>?>>[];
      container.listen(
        addProjectAttachmentsControllerProvider,
        (_, next) => states.add(next),
      );

      await container
          .read(addProjectAttachmentsControllerProvider.notifier)
          .upload(sampleUpload());

      expect(states.first, isA<AsyncLoading<List<ProjectAttachment>?>>());
      expect(states.last.error, failure);
    });

    test('re-reads the plan list when a timeout leaves the outcome '
        'unknown', () async {
      var listCalls = 0;
      when(() => attachments.listAttachments(projectId)).thenAnswer((_) async {
        listCalls++;
        return Right([sampleAttachment()]);
      });
      container.listen(projectAttachmentsProvider(projectId), (_, _) {});
      await container.read(projectAttachmentsProvider(projectId).future);
      const failure = Failure.network(
        message: 'receive timeout',
        kind: NetworkErrorKind.timeout,
      );
      when(
        () => attachments.addAttachments(any()),
      ).thenAnswer((_) async => const Left(failure));
      container.listen(addProjectAttachmentsControllerProvider, (_, _) {});

      await container
          .read(addProjectAttachmentsControllerProvider.notifier)
          .upload(sampleUpload());
      await container.read(projectAttachmentsProvider(projectId).future);

      expect(
        container.read(addProjectAttachmentsControllerProvider).error,
        failure,
      );
      expect(listCalls, 2);
    });

    test('does not re-read the plan list when the server rejected the '
        'upload', () async {
      var listCalls = 0;
      when(() => attachments.listAttachments(projectId)).thenAnswer((_) async {
        listCalls++;
        return Right([sampleAttachment()]);
      });
      container.listen(projectAttachmentsProvider(projectId), (_, _) {});
      await container.read(projectAttachmentsProvider(projectId).future);
      when(() => attachments.addAttachments(any())).thenAnswer(
        (_) async => const Left(Failure.validation(message: 'Invalid.')),
      );
      container.listen(addProjectAttachmentsControllerProvider, (_, _) {});

      await container
          .read(addProjectAttachmentsControllerProvider.notifier)
          .upload(sampleUpload());
      await container.read(projectAttachmentsProvider(projectId).future);

      expect(listCalls, 1);
    });

    group('isPlanUploadOutcomeUnknown', () {
      test('is true for timeouts, dropped connections and cancels', () {
        for (final kind in [
          NetworkErrorKind.timeout,
          NetworkErrorKind.noConnection,
          NetworkErrorKind.cancelled,
        ]) {
          expect(
            isPlanUploadOutcomeUnknown(Failure.network(kind: kind)),
            isTrue,
            reason: kind.name,
          );
        }
      });

      test('is false for a rejected certificate and server answers', () {
        expect(
          isPlanUploadOutcomeUnknown(
            const Failure.network(kind: NetworkErrorKind.badCertificate),
          ),
          isFalse,
        );
        expect(
          isPlanUploadOutcomeUnknown(
            const Failure.businessRule(message: 'Unsupported file type.'),
          ),
          isFalse,
        );
      });
    });

    test('reset returns to idle', () async {
      when(
        () => attachments.addAttachments(any()),
      ).thenAnswer((_) async => Right([sampleAttachment()]));
      final notifier = container.read(
        addProjectAttachmentsControllerProvider.notifier,
      );
      container.listen(addProjectAttachmentsControllerProvider, (_, _) {});
      await notifier.upload(sampleUpload());

      notifier.reset();

      expect(
        container.read(addProjectAttachmentsControllerProvider),
        const AsyncData<List<ProjectAttachment>?>(null),
      );
    });
  });

  group('ProjectStatementExportController', () {
    test('goes loading then data with the export job', () async {
      when(
        () => workspace.exportStatement(any()),
      ).thenAnswer((_) async => Right(sampleExport()));
      final states = <AsyncValue<ProjectStatementExport?>>[];
      container.listen(
        projectStatementExportControllerProvider,
        (_, next) => states.add(next),
      );

      await container
          .read(projectStatementExportControllerProvider.notifier)
          .export(sampleExportRequest());

      expect(states.first, isA<AsyncLoading<ProjectStatementExport?>>());
      expect(states.last.value, sampleExport());
    });

    test('goes loading then error', () async {
      const failure = Failure.rateLimited(message: 'Too many exports.');
      when(
        () => workspace.exportStatement(any()),
      ).thenAnswer((_) async => const Left(failure));
      final states = <AsyncValue<ProjectStatementExport?>>[];
      container.listen(
        projectStatementExportControllerProvider,
        (_, next) => states.add(next),
      );

      await container
          .read(projectStatementExportControllerProvider.notifier)
          .export(sampleExportRequest());

      expect(states.first, isA<AsyncLoading<ProjectStatementExport?>>());
      expect(states.last.error, failure);
    });
  });
}
