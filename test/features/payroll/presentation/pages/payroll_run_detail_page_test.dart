import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/core/config/app_config.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/files/files_providers.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_deduction.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_lookups.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_payment.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_detail.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_pdf.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/shared/widgets/module/form/confirm_action_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:heavens_architecture/shared/widgets/submit_button.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/file_fakes.dart';
import '../../helpers/payroll_router.dart';
import '../../helpers/payroll_scroll.dart';
import '../../payroll_test_data.dart';

void main() {
  late MockPayrollRunRepository runs;
  late MockPayrollDeductionRepository deductions;
  late MockPayrollLookupRepository lookups;

  final draft = runDetail();
  final approved = runDetail(status: 'Approved');
  final runId = draft.run.id;
  final location = '/money/payroll/$runId';

  setUpAll(registerPayrollFallbacks);

  setUp(() {
    runs = MockPayrollRunRepository();
    deductions = MockPayrollDeductionRepository();
    lookups = MockPayrollLookupRepository();
    when(() => runs.listRuns(any())).thenAnswer(
      (_) async => Right<Failure, Paged<PayrollRun>>(onePage([draft.run])),
    );
    when(
      () => runs.getRun(any()),
    ).thenAnswer((_) async => Right<Failure, PayrollRunDetail>(draft));
    when(() => deductions.listDeductions(any())).thenAnswer(
      (_) async => Right<Failure, Paged<PayrollDeduction>>(onePage(const [])),
    );
    when(() => lookups.getWeekStartsOn()).thenAnswer(
      (_) async => const Right<Failure, PayrollWeekDay>(PayrollWeekDay.monday),
    );
    when(() => lookups.listActiveEmployees(any())).thenAnswer(
      (_) async =>
          Right<Failure, Paged<PayrollEmployeeOption>>(onePage(const [])),
    );
    when(() => lookups.listCashAccounts()).thenAnswer(
      (_) async => const Right<Failure, List<PayrollCashAccount>>([
        PayrollCashAccount(
          id: 'a1',
          name: 'Cash in hand',
          isDefault: true,
          isActive: true,
        ),
      ]),
    );
  });

  Future<GoRouter> pump(
    WidgetTester tester, {
    UserRole? role = UserRole.owner,
    Size size = const Size(1280, 900),
  }) => pumpPayrollRoutes(
    tester,
    location: location,
    runs: runs,
    deductions: deductions,
    lookups: lookups,
    role: role,
    size: size,
  );

  Future<void> openLine(WidgetTester tester) async {
    await revealPayroll(tester, find.text('Review line'));
    await tester.tap(find.text('Review line').first);
    await tester.pumpAndSettle();
  }

  for (final size in const [Size(400, 900), Size(1280, 900)]) {
    testWidgets('shows the run and its lines at ${size.width.toInt()} wide', (
      tester,
    ) async {
      await pump(tester, size: size);

      expect(find.text('Approve run'), findsOneWidget);
      expect(find.text('Add missing employees'), findsOneWidget);
      await revealPayroll(tester, find.text('Employee lines'));
      expect(find.text('Employee lines'), findsOneWidget);
      await revealPayroll(tester, find.text('Imran Khan'));
      expect(find.text('Imran Khan'), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('a missing run offers a way back to the list', (tester) async {
    when(() => runs.getRun(any())).thenAnswer(
      (_) async => const Left<Failure, PayrollRunDetail>(
        Failure.notFound(message: 'Payroll run not found'),
      ),
    );
    final router = await pump(tester);

    expect(find.text("Not found, or you don't have access."), findsOneWidget);
    await tester.tap(find.text('Back to payroll'));
    await tester.pumpAndSettle();

    expect(locationOf(router), '/money/payroll');
  });

  testWidgets('a viewer sees the run without approval actions', (
    tester,
  ) async {
    await pump(tester, role: UserRole.viewer);

    expect(find.text('Employee lines'), findsOneWidget);
    expect(find.text('Approve run'), findsNothing);
    expect(find.text('Add missing employees'), findsNothing);
  });

  testWidgets('approving sends the key and reports the confirmed result', (
    tester,
  ) async {
    when(
      () => runs.approve(any()),
    ).thenAnswer((_) async => Right<Failure, PayrollRunDetail>(approved));
    await pump(tester);

    await tester.tap(find.text('Approve run'));
    await tester.pumpAndSettle();
    expect(find.byType(ConfirmActionDialog), findsOneWidget);
    await tester.tap(
      find.descendant(
        of: find.byType(ConfirmActionDialog),
        matching: find.byType(SubmitButton),
      ),
    );
    await tester.pumpAndSettle();

    verify(
      () => runs.approve(
        ApprovePayrollRunParams(
          runId: runId,
          idempotencyKey: IdempotencyKey('key-1'),
        ),
      ),
    ).called(1);
    expect(find.byType(ConfirmActionDialog), findsNothing);
    expect(
      find.text('Payroll run approved. No payment was made.'),
      findsOneWidget,
    );
  });

  testWidgets('a draft line cannot be paid yet', (tester) async {
    await pump(tester);

    await openLine(tester);

    expect(find.textContaining('Mark paid'), findsNothing);
    expect(
      find.textContaining('This line can be paid once the run is approved'),
      findsOneWidget,
    );
    expect(find.text('Cancel payment'), findsOneWidget);
  });

  testWidgets('a retried payment reuses its idempotency key', (tester) async {
    when(
      () => runs.getRun(any()),
    ).thenAnswer((_) async => Right<Failure, PayrollRunDetail>(approved));
    final paid = approved.payments.first.copyWith(
      status: PayrollPaymentStatus.paid,
    );
    var calls = 0;
    when(() => runs.markPaid(any())).thenAnswer((_) async {
      calls++;
      return calls == 1
          ? const Left<Failure, PayrollPayment>(Failure.network())
          : Right<Failure, PayrollPayment>(paid);
    });
    await pump(tester);

    await openLine(tester);
    await tester.tap(find.textContaining('Mark paid ₹'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byKey(const ValueKey('field-mode')),
        matching: find.byType(DropdownButtonFormField<Object?>),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('UPI').last);
    await tester.pumpAndSettle();
    final submit = find.descendant(
      of: find.byType(RecordFormDialog),
      matching: find.byType(SubmitButton),
    );
    await tester.tap(submit);
    await tester.pumpAndSettle();

    expect(find.text('No internet connection'), findsOneWidget);
    expect(find.byType(RecordFormDialog), findsOneWidget);

    await tester.tap(submit);
    await tester.pumpAndSettle();

    final sent = verify(
      () => runs.markPaid(captureAny()),
    ).captured.cast<MarkPayrollPaymentPaidParams>();
    expect(sent, hasLength(2));
    expect(sent.first.mode, PayrollPaymentMode.upi);
    expect(sent.first.paymentId, approved.payments.first.id);
    expect(sent.first.idempotencyKey, sent.last.idempotencyKey);
    expect(find.byType(RecordFormDialog), findsNothing);
    expect(find.text('Payment recorded in the cashbook.'), findsOneWidget);
  });

  testWidgets('cancelling a line needs a reason', (tester) async {
    await pump(tester);

    await openLine(tester);
    await tester.tap(find.text('Cancel payment'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(RecordFormDialog),
        matching: find.byType(SubmitButton),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('This field is required.'), findsOneWidget);
    verifyNever(() => runs.cancelPayment(any()));
  });

  testWidgets('a project allocation hands over to the project workspace', (
    tester,
  ) async {
    final router = await pump(tester);

    await openLine(tester);
    await tester.ensureVisible(find.text('Open project'));
    await tester.tap(find.text('Open project'));
    await tester.pumpAndSettle();

    final projectId = draft.payments.first.allocations.first.projectId;
    expect(
      locationOf(router),
      startsWith('/projects/$projectId/workspace?returnTo='),
    );
  });

  group('payroll PDF', () {
    final pdf = PayrollRunPdf(
      exportId: 'x1',
      status: PayrollExportStatus.completed,
      expiresAtUtc: DateTime.utc(2023, 2, 14, 10),
      createdAtUtc: DateTime.utc(2023, 2, 13, 10),
      fileName: 'payroll_20230206_20230212.pdf',
      sizeBytes: 2048,
      downloadUrl: '/api/v1/files/f1?token=abc',
    );

    Future<void> pumpWithConfig(
      WidgetTester tester, {
      UserRole? role = UserRole.owner,
      Size size = const Size(1280, 900),
    }) => pumpPayrollRoutes(
      tester,
      location: location,
      runs: runs,
      deductions: deductions,
      lookups: lookups,
      role: role,
      size: size,
      overrides: [
        appConfigProvider.overrideWithValue(
          AppConfig.resolve(
            flavor: 'dev',
            apiBaseUrl: 'https://api.test/api/v1',
          ),
        ),
      ],
    );

    Future<void> confirm(WidgetTester tester) async {
      await tester.tap(find.text('PDF link'));
      await tester.pumpAndSettle();
      expect(find.text('Create a PDF link?'), findsOneWidget);
      await tester.tap(
        find.descendant(
          of: find.byType(ConfirmActionDialog),
          matching: find.byType(SubmitButton),
        ),
      );
      await tester.pumpAndSettle();
    }

    for (final size in const [
      Size(400, 900),
      Size(800, 900),
      Size(1280, 900),
    ]) {
      testWidgets('creates the PDF and shows its absolute link at '
          '${size.width.toInt()} wide', (tester) async {
        when(
          () => runs.exportRunPdf(any()),
        ).thenAnswer((_) async => Right<Failure, PayrollRunPdf>(pdf));
        await pumpWithConfig(tester, size: size);

        await confirm(tester);

        verify(
          () => runs.exportRunPdf(
            ExportPayrollRunPdfParams(
              runId: runId,
              idempotencyKey: IdempotencyKey('key-1'),
            ),
          ),
        ).called(1);
        expect(find.byType(ConfirmActionDialog), findsNothing);
        expect(find.text('payroll_20230206_20230212.pdf'), findsOneWidget);
        expect(
          find.text('https://api.test/api/v1/files/f1?token=abc'),
          findsOneWidget,
        );
        expect(find.text('Copy link'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('shows the server error of a failed PDF job', (tester) async {
      when(() => runs.exportRunPdf(any())).thenAnswer(
        (_) async => Right<Failure, PayrollRunPdf>(
          pdf.copyWith(
            status: PayrollExportStatus.failed,
            downloadUrl: null,
            error: 'Renderer unavailable',
          ),
        ),
      );
      await pumpWithConfig(tester);

      await confirm(tester);

      expect(find.text('Payroll PDF failed'), findsOneWidget);
      expect(find.text('Renderer unavailable'), findsOneWidget);
      expect(find.text('Copy link'), findsNothing);
    });

    testWidgets('a failed request keeps the dialog open and reuses the key', (
      tester,
    ) async {
      var calls = 0;
      when(() => runs.exportRunPdf(any())).thenAnswer((_) async {
        calls++;
        return calls == 1
            ? const Left<Failure, PayrollRunPdf>(Failure.network())
            : Right<Failure, PayrollRunPdf>(pdf);
      });
      await pumpWithConfig(tester);

      await confirm(tester);
      expect(find.byType(ConfirmActionDialog), findsOneWidget);
      await tester.tap(
        find.descendant(
          of: find.byType(ConfirmActionDialog),
          matching: find.byType(SubmitButton),
        ),
      );
      await tester.pumpAndSettle();

      final keys = verify(
        () => runs.exportRunPdf(captureAny()),
      ).captured.cast<ExportPayrollRunPdfParams>().map((p) => p.idempotencyKey);
      expect(keys.toSet(), {IdempotencyKey('key-1')});
      expect(find.text('Copy link'), findsOneWidget);
    });

    testWidgets('a viewer is not offered the PDF', (tester) async {
      await pumpWithConfig(tester, role: UserRole.viewer);

      expect(find.text('PDF link'), findsNothing);
      expect(find.text('Download PDF'), findsNothing);
    });

    testWidgets('Open link opens the absolute signed link', (tester) async {
      final launcher = FakeExternalLinkLauncher();
      when(
        () => runs.exportRunPdf(any()),
      ).thenAnswer((_) async => Right<Failure, PayrollRunPdf>(pdf));
      await pumpPayrollRoutes(
        tester,
        location: location,
        runs: runs,
        deductions: deductions,
        lookups: lookups,
        overrides: [
          appConfigProvider.overrideWithValue(
            AppConfig.resolve(
              flavor: 'dev',
              apiBaseUrl: 'https://api.test/api/v1',
            ),
          ),
          externalLinkLauncherProvider.overrideWithValue(launcher),
        ],
      );

      await confirm(tester);
      await tester.tap(find.text('Open link'));
      await tester.pumpAndSettle();

      expect(launcher.opened, [
        Uri.parse('https://api.test/api/v1/files/f1?token=abc'),
      ]);
    });
  });

  group('download PDF', () {
    Future<void> pumpWith(
      WidgetTester tester,
      FakeFileDownloader downloader, {
      UserRole? role = UserRole.owner,
      Size size = const Size(1280, 900),
    }) => pumpPayrollRoutes(
      tester,
      location: location,
      runs: runs,
      deductions: deductions,
      lookups: lookups,
      role: role,
      size: size,
      overrides: [fileDownloaderProvider.overrideWithValue(downloader)],
    );

    for (final size in const [Size(400, 900), Size(1280, 900)]) {
      testWidgets('downloads GET payroll/runs/{runId}/pdf and reports it at '
          '${size.width.toInt()} wide', (tester) async {
        final downloader = FakeFileDownloader(
          result: Right(Uri.parse('file:///downloads/payroll.pdf')),
        );
        await pumpWith(tester, downloader, size: size);

        await tester.tap(find.text('Download PDF'));
        await tester.pumpAndSettle();

        expect(downloader.paths, ['payroll/runs/$runId/pdf']);
        expect(find.text('Payroll PDF saved.'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('a cancelled save says nothing was saved', (tester) async {
      final downloader = FakeFileDownloader();
      await pumpWith(tester, downloader);

      await tester.tap(find.text('Download PDF'));
      await tester.pumpAndSettle();

      expect(
        find.text('Save cancelled. The payroll PDF was not saved.'),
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

  testWidgets(
    'a paid line Open cashbook passes sourceType, sourceId and paidDate',
    (tester) async {
      final paidLine = approved.payments.first.copyWith(
        status: PayrollPaymentStatus.paid,
        paidDate: DateTime.utc(2023, 2, 13),
      );
      when(() => runs.getRun(any())).thenAnswer(
        (_) async => Right<Failure, PayrollRunDetail>(
          PayrollRunDetail(run: approved.run, payments: [paidLine]),
        ),
      );
      final router = await pump(tester);

      await openLine(tester);
      await tester.ensureVisible(find.text('View cashbook'));
      await tester.tap(find.text('View cashbook'));
      await tester.pumpAndSettle();

      final uri = Uri.parse(locationOf(router));
      expect(uri.path, '/money/cashbook');
      expect(uri.queryParameters['sourceType'], 'PayrollPayment');
      expect(uri.queryParameters['sourceId'], paidLine.id);
      expect(uri.queryParameters['from'], '2023-02-13');
      expect(uri.queryParameters['to'], '2023-02-13');
    },
  );
}
