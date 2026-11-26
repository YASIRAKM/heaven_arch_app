import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/files/domain/entities/file_info.dart';
import 'package:heavens_architecture/features/files/domain/repositories/files_repository.dart';
import 'package:heavens_architecture/features/files/presentation/file_labels.dart';
import 'package:heavens_architecture/features/files/presentation/pages/file_viewer_page.dart';
import 'package:heavens_architecture/features/files/presentation/providers/file_controllers.dart';
import 'package:heavens_architecture/features/files/presentation/providers/files_feature_providers.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/pump_app.dart';
import '../fixtures/files_fixtures.dart';

class _MockFilesRepository extends Mock implements FilesRepository {}

void main() {
  late _MockFilesRepository repository;

  setUp(() {
    repository = _MockFilesRepository();
    when(
      () => repository.getFileInfo(fileId),
    ).thenAnswer((_) async => Right(planInfo));
    when(
      () => repository.openFile(fileId),
    ).thenAnswer((_) async => const Right(null));
    when(
      () => repository.saveFile(fileId),
    ).thenAnswer((_) async => Right(Uri.parse('file:///tmp/plan.pdf')));
  });

  group('FileLabels', () {
    test('formats sizes', () {
      expect(FileLabels.size(202), '202 B');
      expect(FileLabels.size(2048), '2.0 KB');
      expect(FileLabels.size(3 * 1024 * 1024), '3.0 MB');
    });

    test('describes a one-page PDF', () {
      expect(FileLabels.kind(planInfo), 'PDF · 1 page');
    });

    test('splits a PascalCase owner type', () {
      expect(FileLabels.ownerType('ProjectAttachment'), 'Project attachment');
    });
  });

  group('controllers', () {
    ProviderContainer container() => ProviderContainer.test(
      overrides: [filesRepositoryProvider.overrideWithValue(repository)],
    );

    test('FileInfoController goes from loading to the file', () async {
      final c = container();
      final sub = c.listen(fileInfoControllerProvider(fileId), (_, _) {});
      addTearDown(sub.close);

      expect(c.read(fileInfoControllerProvider(fileId)).isLoading, isTrue);
      expect(await c.read(fileInfoControllerProvider(fileId).future), planInfo);
    });

    test('FileInfoController goes from loading to the failure', () async {
      const failure = Failure.notFound(message: 'Missing');
      when(
        () => repository.getFileInfo(fileId),
      ).thenAnswer((_) async => const Left<Failure, FileInfo>(failure));
      final c = container();
      final sub = c.listen(fileInfoControllerProvider(fileId), (_, _) {});
      addTearDown(sub.close);

      await expectLater(
        c.read(fileInfoControllerProvider(fileId).future),
        throwsA(failure),
      );
      verify(() => repository.getFileInfo(fileId)).called(1);
    });

    test('FileActionController reports an opened file', () async {
      final c = container();
      final sub = c.listen(fileActionControllerProvider, (_, _) {});
      addTearDown(sub.close);

      await c.read(fileActionControllerProvider.notifier).open(fileId);

      expect(
        c.read(fileActionControllerProvider).result,
        FileActionOutcome.opened,
      );
    });

    test('FileActionController treats no location as silent', () async {
      when(
        () => repository.saveFile(fileId),
      ).thenAnswer((_) async => const Right(null));
      final c = container();
      final sub = c.listen(fileActionControllerProvider, (_, _) {});
      addTearDown(sub.close);

      await c.read(fileActionControllerProvider.notifier).save(fileId);

      expect(
        c.read(fileActionControllerProvider).result,
        FileActionOutcome.noLocation,
      );
    });

    test('FileActionController keeps the failure', () async {
      const failure = Failure.fileAccess(message: 'disk full');
      when(
        () => repository.saveFile(fileId),
      ).thenAnswer((_) async => const Left<Failure, Uri?>(failure));
      final c = container();
      final sub = c.listen(fileActionControllerProvider, (_, _) {});
      addTearDown(sub.close);

      await c.read(fileActionControllerProvider.notifier).save(fileId);

      expect(c.read(fileActionControllerProvider).failure, failure);
      expect(c.read(fileActionControllerProvider).isRunning, isFalse);
    });

    test('FileActionController saves a shared link', () async {
      when(
        () => repository.saveSharedFile('tok'),
      ).thenAnswer((_) async => Right(Uri.parse('file:///tmp/x.pdf')));
      final c = container();
      final sub = c.listen(fileActionControllerProvider, (_, _) {});
      addTearDown(sub.close);

      await c.read(fileActionControllerProvider.notifier).saveShared('tok');

      expect(
        c.read(fileActionControllerProvider).result,
        FileActionOutcome.saved,
      );
    });
  });

  group('FileViewerPage', () {
    Future<void> pumpPage(
      WidgetTester tester, {
      Size size = const Size(1280, 900),
    }) async {
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpApp(
        const FileViewerPage(fileId: fileId),
        overrides: [filesRepositoryProvider.overrideWithValue(repository)],
      );
      await tester.pumpAndSettle();
    }

    testWidgets('shows the file details', (tester) async {
      await pumpPage(tester);

      expect(find.text('plan.pdf'), findsOneWidget);
      expect(find.text('202 B'), findsOneWidget);
      expect(find.text('Project attachment'), findsOneWidget);
    });

    testWidgets('Open calls the use case and confirms', (tester) async {
      await pumpPage(tester);

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      verify(() => repository.openFile(fileId)).called(1);
      expect(find.text('Opened in a new window.'), findsOneWidget);
    });

    testWidgets('a failed download shows the shared message', (tester) async {
      when(() => repository.saveFile(fileId)).thenAnswer(
        (_) async => const Left(Failure.fileAccess(message: 'disk full')),
      );
      await pumpPage(tester);

      await tester.tap(find.text('Download'));
      await tester.pumpAndSettle();

      expect(
        find.text('Could not open or save the file on this device.'),
        findsOneWidget,
      );
    });

    testWidgets('a missing file shows not found without retry', (
      tester,
    ) async {
      when(() => repository.getFileInfo(fileId)).thenAnswer(
        (_) async => const Left(Failure.notFound(message: 'Missing')),
      );
      await pumpPage(tester);

      expect(find.text("Not found, or you don't have access."), findsOne);
      expect(find.text('Try again'), findsNothing);
    });

    testWidgets('fits 320 wide at 2x text', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await pumpPage(tester, size: const Size(320, 800));

      expect(tester.takeException(), isNull);
    });
  });
}
