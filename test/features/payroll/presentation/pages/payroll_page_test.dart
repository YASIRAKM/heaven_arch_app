import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_deduction.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_lookups.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_detail.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:heavens_architecture/shared/widgets/submit_button.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/payroll_router.dart';
import '../../helpers/payroll_scroll.dart';
import '../../payroll_test_data.dart';

void main() {
  late MockPayrollRunRepository runs;
  late MockPayrollDeductionRepository deductions;
  late MockPayrollLookupRepository lookups;

  final detail = runDetail();
  final runId = detail.run.id;

  setUpAll(registerPayrollFallbacks);

  setUp(() {
    runs = MockPayrollRunRepository();
    deductions = MockPayrollDeductionRepository();
    lookups = MockPayrollLookupRepository();
    when(() => runs.listRuns(any())).thenAnswer(
      (_) async => Right<Failure, Paged<PayrollRun>>(onePage([detail.run])),
    );
    when(
      () => runs.getRun(any()),
    ).thenAnswer((_) async => Right<Failure, PayrollRunDetail>(detail));
    when(() => deductions.listDeductions(any())).thenAnswer(
      (_) async =>
          Right<Failure, Paged<PayrollDeduction>>(onePage([deduction()])),
    );
    when(() => lookups.getWeekStartsOn()).thenAnswer(
      (_) async => const Right<Failure, PayrollWeekDay>(PayrollWeekDay.monday),
    );
    when(() => lookups.listActiveEmployees(any())).thenAnswer(
      (_) async => Right<Failure, Paged<PayrollEmployeeOption>>(
        onePage(const [
          PayrollEmployeeOption(id: 'e1', fullName: 'Imran Khan'),
        ]),
      ),
    );
    when(() => lookups.listCashAccounts()).thenAnswer(
      (_) async => const Right<Failure, List<PayrollCashAccount>>([]),
    );
  });

  Future<GoRouter> pump(
    WidgetTester tester, {
    String location = '/money/payroll',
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

  Finder inDialog(Finder matching) =>
      find.descendant(of: find.byType(RecordFormDialog), matching: matching);

  for (final size in const [Size(400, 900), Size(1280, 900)]) {
    testWidgets('shows the runs at ${size.width.toInt()} wide', (
      tester,
    ) async {
      await pump(tester, size: size);

      expect(find.text('Weekly payroll'), findsWidgets);
      await revealPayroll(tester, find.text('Review before approval'));
      expect(find.text('Review before approval'), findsOneWidget);
      await revealPayroll(tester, find.text('Payroll runs'));
      expect(find.text('Payroll runs'), findsOneWidget);
      await revealPayroll(tester, find.text('Review run'));
      expect(find.text('Review run'), findsWidgets);
      expect(tester.takeException(), isNull);
    });

    testWidgets('shows the deductions at ${size.width.toInt()} wide', (
      tester,
    ) async {
      await pump(
        tester,
        location: '/money/payroll?view=deductions',
        size: size,
      );

      expect(find.text('Imran Khan'), findsWidgets);
      expect(find.text('Damaged tool'), findsWidgets);
      expect(find.text('Open deduction'), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('shows the server failure with a retry', (tester) async {
    when(() => runs.listRuns(any())).thenAnswer(
      (_) async => const Left<Failure, Paged<PayrollRun>>(Failure.network()),
    );

    await pump(tester);

    expect(find.text('No internet connection'), findsWidgets);
    expect(find.text('Try again'), findsWidgets);
  });

  testWidgets('shows the empty state with the generate action', (
    tester,
  ) async {
    when(() => runs.listRuns(any())).thenAnswer(
      (_) async => Right<Failure, Paged<PayrollRun>>(onePage(const [])),
    );

    await pump(tester);

    expect(find.text('No payroll runs yet'), findsOneWidget);
  });

  testWidgets('a status chip puts the filter in the URL', (tester) async {
    final router = await pump(tester);

    final chip = find.widgetWithText(ChoiceChip, 'Cancelled');
    await revealPayroll(tester, chip);
    await tester.tap(chip);
    await tester.pumpAndSettle();

    expect(locationOf(router), '/money/payroll?status=cancelled');
    final params = verify(
      () => runs.listRuns(captureAny()),
    ).captured.cast<ListPayrollRunsParams>();
    expect(params.last.status, PayrollRunStatus.cancelled);
  });

  testWidgets('reviewing a run opens its detail route', (tester) async {
    final router = await pump(tester, size: const Size(400, 900));

    await revealPayroll(tester, find.text('Review run'));
    await tester.tap(find.text('Review run').first);
    await tester.pumpAndSettle();

    expect(locationOf(router), '/money/payroll/$runId');
    await revealPayroll(tester, find.text('Employee lines'));
    expect(find.text('Employee lines'), findsOneWidget);
  });

  testWidgets('a viewer cannot generate and loads no settings', (
    tester,
  ) async {
    await pump(tester, role: UserRole.viewer);

    expect(buttonLabelled(tester, 'Generate draft').onPressed, isNull);
    verifyNever(() => lookups.getWeekStartsOn());
    verifyNever(() => lookups.listActiveEmployees(any()));
  });

  testWidgets('a viewer cannot add a deduction', (tester) async {
    await pump(
      tester,
      location: '/money/payroll?view=deductions',
      role: UserRole.viewer,
    );

    expect(buttonLabelled(tester, 'Add deduction').onPressed, isNull);
  });

  testWidgets('shows the Attendance handoff week', (tester) async {
    await pump(tester, location: '/money/payroll?week=2023-02-08');

    expect(
      find.textContaining('Payroll opened from Attendance'),
      findsOneWidget,
    );
  });

  testWidgets(
    'generating the handed-over week opens the confirmed run',
    (tester) async {
      when(
        () => runs.generate(any()),
      ).thenAnswer((_) async => Right<Failure, PayrollRunDetail>(detail));
      final router = await pump(
        tester,
        location: '/money/payroll?week=2023-02-08',
      );

      await tester.tap(find.text('Generate draft').first);
      await tester.pumpAndSettle();
      await tester.tap(inDialog(find.byType(SubmitButton)));
      await tester.pumpAndSettle();

      final params =
          verify(() => runs.generate(captureAny())).captured.single
              as GeneratePayrollParams;
      expect(params.weekStart, DateTime.utc(2023, 2, 6));
      expect(params.employeeIds, isNull);
      expect(params.idempotencyKey.value, 'key-1');
      expect(locationOf(router), '/money/payroll/$runId');
      expect(find.text('Payroll draft generated.'), findsOneWidget);
    },
  );

  testWidgets(
    'generating an already approved week says nothing was generated',
    (tester) async {
      final approved = runDetail(status: 'Approved');
      when(
        () => runs.generate(any()),
      ).thenAnswer((_) async => Right<Failure, PayrollRunDetail>(approved));
      final router = await pump(
        tester,
        location: '/money/payroll?week=2023-02-08',
      );

      await tester.tap(find.text('Generate draft').first);
      await tester.pumpAndSettle();
      await tester.tap(inDialog(find.byType(SubmitButton)));
      await tester.pumpAndSettle();

      expect(locationOf(router), '/money/payroll/${approved.run.id}');
      expect(
        find.text(
          "This week's run is already approved; nothing was generated.",
        ),
        findsOneWidget,
      );
      expect(find.text('Payroll draft generated.'), findsNothing);
    },
  );

  testWidgets('a rejected generate keeps the form open with the field error', (
    tester,
  ) async {
    when(() => runs.generate(any())).thenAnswer(
      (_) async => const Left<Failure, PayrollRunDetail>(
        Failure.validation(
          message: 'Validation failed',
          fields: {
            'notes': ['Notes must be 1000 characters or fewer.'],
          },
        ),
      ),
    );
    await pump(tester, location: '/money/payroll?week=2023-02-08');

    await tester.tap(find.text('Generate draft').first);
    await tester.pumpAndSettle();
    await tester.tap(inDialog(find.byType(SubmitButton)));
    await tester.pumpAndSettle();

    expect(find.byType(RecordFormDialog), findsOneWidget);
    expect(
      find.text('Notes must be 1000 characters or fewer.'),
      findsOneWidget,
    );
  });

  testWidgets('a week is required before generating', (tester) async {
    await pump(tester);

    await tester.tap(find.text('Generate draft').first);
    await tester.pumpAndSettle();
    await tester.tap(inDialog(find.byType(SubmitButton)));
    await tester.pumpAndSettle();

    expect(find.text('This field is required.'), findsOneWidget);
    verifyNever(() => runs.generate(any()));
  });

  testWidgets('preserves returnTo from URL into run detail', (tester) async {
    final router = await pump(
      tester,
      location:
          '/money/payroll?returnTo=%2Foperations%2Fattendance&returnLabel=Attendance',
    );

    expect(find.text('Back to Attendance'), findsOneWidget);
    await revealPayroll(tester, find.text('Review run'));
    await tester.tap(find.text('Review run').first);
    await tester.pumpAndSettle();

    final uri = Uri.parse(locationOf(router));
    expect(uri.path, '/money/payroll/$runId');
    expect(uri.queryParameters['returnTo'], '/operations/attendance');
    expect(uri.queryParameters['returnLabel'], 'Attendance');
  });
}
