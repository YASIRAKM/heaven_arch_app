import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/files/files_providers.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_status.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_permissions.dart';
import 'package:heavens_architecture/shared/widgets/labeled_text_field.dart';
import 'package:heavens_architecture/shared/widgets/module/form/confirm_action_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/file_fakes.dart';
import '../../fixtures/quotation_fixtures.dart';
import '../../helpers/quotations_router.dart';
import '../../quotation_mocks.dart';

const _detail = '/money/quotations/$quotationId';

void main() {
  setUpAll(registerQuotationFallbacks);

  MockQuotationsRepository repositoryWith(QuotationStatus status) =>
      stubbedRepository(
        detail: quotation(status: status),
        rows: [summary(status: status)],
      );

  Finder inDialog<T>(Finder matching) =>
      find.descendant(of: find.byType(T), matching: matching);

  for (final size in const [Size(400, 900), Size(1280, 900)]) {
    testWidgets('shows the quotation at ${size.width.toInt()} wide', (
      tester,
    ) async {
      await pumpQuotationsRoutes(
        tester,
        location: _detail,
        repository: repositoryWith(QuotationStatus.approved),
        size: size,
      );

      expect(find.text('QT-2043 · Initial'), findsOneWidget);
      expect(find.text('Approved'), findsWidgets);
      // The history card sits below the cost structure, built lazily.
      await tester.scrollUntilVisible(
        find.text('Revision history'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Revision history'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('a missing quotation offers a way back to the list', (
    tester,
  ) async {
    final repository = stubbedRepository();
    when(() => repository.getQuotation(any())).thenAnswer(
      (_) async =>
          const Left<Failure, Quotation>(Failure.notFound(message: 'x')),
    );
    final router = await pumpQuotationsRoutes(
      tester,
      location: _detail,
      repository: repository,
    );

    expect(find.text("Not found, or you don't have access."), findsWidgets);
    await tester.tap(find.text('Back to quotations'));
    await tester.pumpAndSettle();
    expect(locationOf(router), '/money/quotations');
  });

  testWidgets('an owner sees approve and reject on a submitted version', (
    tester,
  ) async {
    await pumpQuotationsRoutes(
      tester,
      location: _detail,
      repository: repositoryWith(QuotationStatus.submitted),
    );

    expect(find.text('Approve quotation'), findsOneWidget);
    expect(find.text('Reject'), findsOneWidget);
    expect(find.text('Revise'), findsOneWidget);
    expect(find.text('Edit draft'), findsNothing);
  });

  for (final role in [UserRole.siteSupervisor, UserRole.viewer]) {
    testWidgets('a ${role.name} sees no write actions', (tester) async {
      await pumpQuotationsRoutes(
        tester,
        location: _detail,
        repository: repositoryWith(QuotationStatus.submitted),
        role: role,
      );

      expect(find.text('Approve quotation'), findsNothing);
      expect(find.text('Reject'), findsNothing);
      expect(find.text('Revise'), findsNothing);
      expect(find.text('Open project workspace'), findsOneWidget);
    });
  }

  testWidgets('submitting a draft calls the API once confirmed', (
    tester,
  ) async {
    final repository = repositoryWith(QuotationStatus.draft);
    when(() => repository.submitQuotation(any())).thenAnswer(
      (_) async => Right<Failure, Quotation>(
        quotation(status: QuotationStatus.submitted),
      ),
    );
    await pumpQuotationsRoutes(
      tester,
      location: _detail,
      repository: repository,
    );

    await tester.tap(find.text('Submit for review'));
    await tester.pumpAndSettle();
    await tester.tap(inDialog<ConfirmActionDialog>(find.text('Submit')));
    await tester.pumpAndSettle();

    verify(() => repository.submitQuotation(quotationId)).called(1);
    expect(find.byType(ConfirmActionDialog), findsNothing);
    expect(find.text('QT-2043 submitted for review.'), findsOneWidget);
  });

  testWidgets('approving sends an idempotency key and the notes', (
    tester,
  ) async {
    final repository = repositoryWith(QuotationStatus.submitted);
    when(
      () => repository.approveQuotation(
        any(),
        idempotencyKey: any(named: 'idempotencyKey'),
        notes: any(named: 'notes'),
      ),
    ).thenAnswer(
      (_) async => Right<Failure, Quotation>(
        quotation(status: QuotationStatus.approved),
      ),
    );
    await pumpQuotationsRoutes(
      tester,
      location: _detail,
      repository: repository,
    );

    await tester.tap(find.text('Approve quotation'));
    await tester.pumpAndSettle();
    await tester.enterText(
      inDialog<RecordFormDialog>(find.byType(EditableText)),
      'Approved by client on call',
    );
    await tester.tap(inDialog<RecordFormDialog>(find.text('Approve')));
    await tester.pumpAndSettle();

    final captured = verify(
      () => repository.approveQuotation(
        quotationId,
        idempotencyKey: captureAny(named: 'idempotencyKey'),
        notes: 'Approved by client on call',
      ),
    ).captured;
    expect(captured.single, isA<IdempotencyKey>());
    expect(find.byType(RecordFormDialog), findsNothing);
  });

  testWidgets('a retried approval reuses its idempotency key', (tester) async {
    final repository = repositoryWith(QuotationStatus.submitted);
    when(
      () => repository.approveQuotation(
        any(),
        idempotencyKey: any(named: 'idempotencyKey'),
        notes: any(named: 'notes'),
      ),
    ).thenAnswer(
      (_) async => const Left<Failure, Quotation>(Failure.network()),
    );
    await pumpQuotationsRoutes(
      tester,
      location: _detail,
      repository: repository,
    );

    await tester.tap(find.text('Approve quotation'));
    await tester.pumpAndSettle();
    final approve = inDialog<RecordFormDialog>(find.text('Approve'));
    await tester.tap(approve);
    await tester.pumpAndSettle();
    expect(find.byType(RecordFormDialog), findsOneWidget);
    expect(find.text('No internet connection'), findsOneWidget);
    await tester.tap(approve);
    await tester.pumpAndSettle();

    final keys = verify(
      () => repository.approveQuotation(
        quotationId,
        idempotencyKey: captureAny(named: 'idempotencyKey'),
        notes: any(named: 'notes'),
      ),
    ).captured;
    expect(keys, hasLength(2));
    expect(keys.first, keys.last);
  });

  testWidgets('rejecting needs a reason', (tester) async {
    final repository = repositoryWith(QuotationStatus.submitted);
    when(() => repository.rejectQuotation(any(), any())).thenAnswer(
      (_) async => Right<Failure, Quotation>(
        quotation(
          status: QuotationStatus.rejected,
          rejectReason: 'Revise the roof rate',
        ),
      ),
    );
    await pumpQuotationsRoutes(
      tester,
      location: _detail,
      repository: repository,
    );

    await tester.tap(find.text('Reject'));
    await tester.pumpAndSettle();
    final reject = inDialog<RecordFormDialog>(find.text('Reject'));
    await tester.tap(reject);
    await tester.pumpAndSettle();
    expect(find.text('This field is required.'), findsOneWidget);
    verifyNever(() => repository.rejectQuotation(any(), any()));

    await tester.enterText(
      inDialog<RecordFormDialog>(find.byType(EditableText)),
      'Revise the roof rate',
    );
    await tester.tap(reject);
    await tester.pumpAndSettle();

    verify(
      () => repository.rejectQuotation(quotationId, 'Revise the roof rate'),
    ).called(1);
  });

  testWidgets('revising opens the new draft revision', (tester) async {
    final repository = repositoryWith(QuotationStatus.rejected);
    when(() => repository.reviseQuotation(any())).thenAnswer(
      (_) async => Right<Failure, Quotation>(
        quotation(id: revisionId, version: 2),
      ),
    );
    final router = await pumpQuotationsRoutes(
      tester,
      location: _detail,
      repository: repository,
    );

    await tester.tap(find.text('Revise'));
    await tester.pumpAndSettle();
    await tester.tap(
      inDialog<ConfirmActionDialog>(find.text('Create revision')),
    );
    await tester.pumpAndSettle();

    verify(() => repository.reviseQuotation(quotationId)).called(1);
    expect(Uri.parse(locationOf(router)).path, '/money/quotations/$revisionId');
  });

  testWidgets('revise is disabled while another revision is open', (
    tester,
  ) async {
    final repository = stubbedRepository(
      detail: quotation(status: QuotationStatus.approved),
      rows: [
        summary(status: QuotationStatus.approved),
        summary(id: revisionId, version: 2),
      ],
    );
    await pumpQuotationsRoutes(
      tester,
      location: _detail,
      repository: repository,
    );

    final button = tester.widget<ButtonStyleButton>(
      find.ancestor(
        of: find.text('Revise'),
        matching: find.bySubtype<ButtonStyleButton>(),
      ),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('editing a draft saves the changed title', (tester) async {
    final repository = repositoryWith(QuotationStatus.draft);
    when(() => repository.updateQuotation(any(), any())).thenAnswer(
      (_) async => Right<Failure, Quotation>(quotation()),
    );
    await pumpQuotationsRoutes(
      tester,
      location: _detail,
      repository: repository,
    );

    await tester.tap(find.text('Edit draft'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.descendant(
        of: find.byWidgetPredicate(
          (w) => w is LabeledTextField && w.label == 'Title',
        ),
        matching: find.byType(EditableText),
      ),
      'Initial, revised scope',
    );
    await tester.tap(find.text('Save changes'));
    await tester.pumpAndSettle();

    verify(() => repository.updateQuotation(quotationId, any())).called(1);
  });

  testWidgets('the project workspace link carries a way back', (
    tester,
  ) async {
    await pumpQuotationsRoutes(
      tester,
      location: _detail,
      repository: repositoryWith(QuotationStatus.approved),
    );

    await tester.tap(find.text('Open project workspace'));
    await tester.pumpAndSettle();

    expect(
      find.text('Workspace $projectId tab quotations back to $_detail'),
      findsOneWidget,
    );
  });

  ButtonStyleButton buttonLabelled(WidgetTester tester, String label) =>
      tester.widget<ButtonStyleButton>(
        find.ancestor(
          of: find.text(label),
          matching: find.bySubtype<ButtonStyleButton>(),
        ),
      );

  group('the revise confirmation states what happens to this version', () {
    final cases = {
      QuotationStatus.submitted:
          'This submitted version is withdrawn: it becomes Superseded and '
          'can no longer be approved or rejected.',
      QuotationStatus.rejected: 'This rejected version becomes Superseded.',
      QuotationStatus.approved:
          'This approved version stays in force, and keeps its project '
          'credit, until the new revision is approved.',
    };
    for (final MapEntry(key: status, value: consequence) in cases.entries) {
      testWidgets('for a ${status.name} source', (tester) async {
        await pumpQuotationsRoutes(
          tester,
          location: _detail,
          repository: repositoryWith(status),
        );

        await tester.tap(find.text('Revise'));
        await tester.pumpAndSettle();

        expect(
          inDialog<ConfirmActionDialog>(find.textContaining(consequence)),
          findsOneWidget,
        );
        expect(find.textContaining('kept unchanged'), findsNothing);
      });
    }
  });

  group('on a closed project', () {
    testWidgets('approve and revise are disabled with a reason, reject is '
        'not', (tester) async {
      await pumpQuotationsRoutes(
        tester,
        location: _detail,
        repository: stubbedRepository(
          detail: quotation(status: QuotationStatus.submitted),
          rows: [summary(status: QuotationStatus.submitted)],
          projectClosed: true,
        ),
      );

      expect(find.text(quotationProjectClosedReason), findsWidgets);
      expect(buttonLabelled(tester, 'Approve quotation').onPressed, isNull);
      expect(buttonLabelled(tester, 'Revise').onPressed, isNull);
      // RejectAsync has no project-open check on the server.
      expect(buttonLabelled(tester, 'Reject').onPressed, isNotNull);
    });

    testWidgets('edit is disabled with a reason, submit is not', (
      tester,
    ) async {
      await pumpQuotationsRoutes(
        tester,
        location: _detail,
        repository: stubbedRepository(
          detail: quotation(),
          rows: [summary()],
          projectClosed: true,
        ),
      );

      expect(buttonLabelled(tester, 'Edit draft').onPressed, isNull);
      // SubmitAsync has no project-open check on the server.
      expect(buttonLabelled(tester, 'Submit for review').onPressed, isNotNull);
    });

    testWidgets('an open project shows no closed notice', (tester) async {
      await pumpQuotationsRoutes(
        tester,
        location: _detail,
        repository: repositoryWith(QuotationStatus.submitted),
      );

      expect(find.text(quotationProjectClosedReason), findsNothing);
      expect(buttonLabelled(tester, 'Approve quotation').onPressed, isNotNull);
    });
  });

  group('download PDF', () {
    Future<void> pumpWith(
      WidgetTester tester,
      FakeFileDownloader downloader, {
      UserRole? role = UserRole.owner,
      Size size = const Size(1280, 900),
      QuotationStatus status = QuotationStatus.approved,
    }) => pumpQuotationsRoutes(
      tester,
      location: _detail,
      repository: repositoryWith(status),
      role: role,
      size: size,
      overrides: [fileDownloaderProvider.overrideWithValue(downloader)],
    );

    for (final size in const [Size(400, 900), Size(1280, 900)]) {
      testWidgets('downloads GET quotations/{id}/pdf and reports it at '
          '${size.width.toInt()} wide', (tester) async {
        final downloader = FakeFileDownloader(
          result: Right(Uri.parse('file:///downloads/QT-2043-v1.pdf')),
        );
        await pumpWith(tester, downloader, size: size);

        await tester.ensureVisible(find.text('Download PDF'));
        await tester.tap(find.text('Download PDF'));
        await tester.pumpAndSettle();

        expect(downloader.paths, ['quotations/$quotationId/pdf']);
        expect(find.text('QT-2043-v1.pdf saved.'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('a viewer can download a draft too (any member)', (
      tester,
    ) async {
      final downloader = FakeFileDownloader();
      await pumpWith(
        tester,
        downloader,
        role: UserRole.viewer,
        status: QuotationStatus.draft,
      );

      await tester.tap(find.text('Download PDF'));
      await tester.pumpAndSettle();

      expect(downloader.paths, hasLength(1));
      expect(
        find.text('Save cancelled. QT-2043-v1.pdf was not saved.'),
        findsOneWidget,
      );
    });

    testWidgets('a failed download shows the failure message', (tester) async {
      final downloader = FakeFileDownloader(
        result: const Left(Failure.fileAccess(message: 'disk full')),
      );
      await pumpWith(tester, downloader);

      await tester.tap(find.text('Download PDF'));
      await tester.pumpAndSettle();

      expect(
        find.text('Could not open or save the file on this device.'),
        findsOneWidget,
      );
    });
  });
}
