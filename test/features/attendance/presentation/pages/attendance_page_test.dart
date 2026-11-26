import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_employee_option.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_list_query.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_project_option.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/attendance_fixtures.dart';
import '../../helpers/attendance_mocks.dart';
import '../../helpers/attendance_router.dart';

void main() {
  late MockAttendanceRepository repository;
  late MockAttendanceLookupRepository lookups;

  const register = '/operations/attendance?date=2026-10-29';

  setUpAll(registerAttendanceFallbacks);

  setUp(() {
    repository = MockAttendanceRepository();
    lookups = MockAttendanceLookupRepository();
    when(() => repository.getAttendance(any())).thenAnswer(
      (_) async => Right<Failure, Paged<AttendanceRecord>>(
        pageOf([
          sampleRecord(),
          sampleRecord(
            id: 'a2',
            employeeId: 'e2',
            employeeName: 'Naveen P.',
            projectId: null,
            projectName: null,
          ),
        ]),
      ),
    );
    when(
      () => lookups.getWeekStartDay(),
    ).thenAnswer((_) async => const Right(DateTime.monday));
    when(() => lookups.getActiveEmployees()).thenAnswer(
      (_) async =>
          const Right<Failure, List<AttendanceEmployeeOption>>(sampleEmployees),
    );
    when(() => lookups.getProjects()).thenAnswer(
      (_) async =>
          const Right<Failure, List<AttendanceProjectOption>>(sampleProjects),
    );
  });

  Future<GoRouter> pump(
    WidgetTester tester, {
    String location = register,
    UserRole? role = UserRole.owner,
    Size size = const Size(1280, 900),
  }) => pumpAttendanceRoutes(
    tester,
    location: location,
    repository: repository,
    lookups: lookups,
    role: role,
    size: size,
  );

  ButtonStyleButton buttonLabelled(WidgetTester tester, String label) =>
      tester.widget<ButtonStyleButton>(
        find
            .ancestor(
              of: find.text(label),
              matching: find.bySubtype<ButtonStyleButton>(),
            )
            .first,
      );

  for (final size in const [Size(400, 900), Size(1280, 900)]) {
    testWidgets('shows the daily register at ${size.width.toInt()} wide', (
      tester,
    ) async {
      await pump(tester, size: size);

      expect(find.text('Daily register'), findsOneWidget);
      expect(find.text('Ravi Kumar'), findsWidgets);
      // Compact widths build the rows lazily below the counts and filters.
      await tester.scrollUntilVisible(
        find.text('Naveen P.'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Naveen P.'), findsWidgets);
      expect(find.text('Unassigned'), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('the day in the URL is the requested range', (tester) async {
    await pump(tester);

    final sent = verify(
      () => repository.getAttendance(captureAny()),
    ).captured.cast<AttendanceListQuery>();
    final list = sent.firstWhere((q) => q.pageSize != 1);
    expect(list.from, DateTime.utc(2026, 10, 29));
    expect(list.to, DateTime.utc(2026, 10, 29));
  });

  testWidgets('the weekly register goes into the URL', (tester) async {
    final router = await pump(tester);

    await tester.tap(find.text('Weekly register'));
    await tester.pumpAndSettle();

    final uri = Uri.parse(locationOf(router));
    expect(uri.queryParameters['view'], 'week');
    expect(uri.queryParameters['date'], '2026-10-29');
  });

  testWidgets('a status chip goes into the URL', (tester) async {
    final router = await pump(tester);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Half day'));
    await tester.pumpAndSettle();

    expect(Uri.parse(locationOf(router)).queryParameters['status'], 'halfDay');
  });

  testWidgets('opening a row goes to its detail with a way back', (
    tester,
  ) async {
    final router = await pump(tester);

    await tester.tap(find.text('Open record').first);
    await tester.pumpAndSettle();

    final uri = Uri.parse(locationOf(router));
    expect(uri.path, '/operations/attendance/a1');
    expect(uri.queryParameters['returnTo'], register);
  });

  testWidgets('Review payroll hands the week to payroll', (tester) async {
    final router = await pump(tester);

    await tester.tap(find.text('Review payroll'));
    await tester.pumpAndSettle();

    final uri = Uri.parse(locationOf(router));
    expect(uri.path, '/money/payroll');
    expect(uri.queryParameters['week'], '2026-10-29');
    expect(find.text('Payroll stand-in'), findsOneWidget);
  });

  testWidgets('a Site Supervisor records but has no payroll handoff', (
    tester,
  ) async {
    await pump(tester, role: UserRole.siteSupervisor);

    expect(find.text('Review payroll'), findsNothing);
    expect(buttonLabelled(tester, 'Record attendance').onPressed, isNotNull);
  });

  testWidgets('a Viewer cannot record attendance', (tester) async {
    await pump(tester, role: UserRole.viewer);

    expect(buttonLabelled(tester, 'Record attendance').onPressed, isNull);
  });

  testWidgets('Record attendance opens the form with the day and employees', (
    tester,
  ) async {
    await pump(tester);

    await tester.tap(find.text('Record attendance').first);
    await tester.pumpAndSettle();

    expect(find.byType(RecordFormDialog), findsOneWidget);
    expect(find.text('Save attendance'), findsOneWidget);
    verify(() => lookups.getActiveEmployees()).called(1);
    verify(() => lookups.getProjects()).called(1);
  });

  testWidgets('a failed load offers a retry', (tester) async {
    when(
      () => repository.getAttendance(any()),
    ).thenAnswer((_) async => const Left(Failure.network()));

    await pump(tester);

    expect(find.text('Try again'), findsWidgets);
  });
}
