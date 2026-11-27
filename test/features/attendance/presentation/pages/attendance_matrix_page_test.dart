import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_list_query.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/attendance_fixtures.dart';
import '../../helpers/attendance_mocks.dart';
import '../../helpers/attendance_router.dart';

void main() {
  late MockAttendanceRepository repository;
  late MockAttendanceLookupRepository lookups;

  const matrix = '/operations/attendance?date=2026-10-29&view=matrix';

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
            status: AttendanceStatus.halfDay,
          ).copyWith(workDate: DateTime.utc(2026, 10, 27)),
        ]),
      ),
    );
    when(
      () => lookups.getWeekStartDay(),
    ).thenAnswer((_) async => const Right(DateTime.monday));
  });

  Future<GoRouter> pump(
    WidgetTester tester, {
    String location = matrix,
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

  for (final size in const [Size(400, 900), Size(800, 900), Size(1280, 900)]) {
    testWidgets('shows the weekly matrix at ${size.width.toInt()} wide', (
      tester,
    ) async {
      await pump(tester, size: size);

      expect(find.text('Weekly matrix'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Ravi Kumar'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Ravi Kumar'), findsOneWidget);
      expect(
        find.bySemanticsLabel(RegExp('^Ravi Kumar, .*: Full day')),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('reads the whole business week, every status', (tester) async {
    await pump(tester);

    final sent = verify(
      () => repository.getAttendance(captureAny()),
    ).captured.cast<AttendanceListQuery>().single;
    expect(sent.from, DateTime.utc(2026, 10, 26));
    expect(sent.to, DateTime.utc(2026, 11));
    expect(sent.status, isNull);
  });

  testWidgets('the matrix tab goes into the URL', (tester) async {
    final router = await pump(
      tester,
      location: '/operations/attendance?date=2026-10-29',
    );

    await tester.tap(find.text('Weekly matrix'));
    await tester.pumpAndSettle();

    final uri = Uri.parse(locationOf(router));
    expect(uri.queryParameters['view'], 'matrix');
    expect(uri.queryParameters['date'], '2026-10-29');
  });

  testWidgets('a day cell opens its record with a way back', (tester) async {
    final router = await pump(tester);

    await tester.tap(
      find.bySemanticsLabel(RegExp(r'^Naveen P\., .*: Half day')),
    );
    await tester.pumpAndSettle();

    final uri = Uri.parse(locationOf(router));
    expect(uri.path, '/operations/attendance/a2');
    expect(uri.queryParameters['returnTo'], matrix);
  });

  testWidgets('hands the week to payroll', (tester) async {
    final router = await pump(tester);

    await tester.tap(find.text('Review payroll for this week'));
    await tester.pumpAndSettle();

    final uri = Uri.parse(locationOf(router));
    expect(uri.path, '/money/payroll');
    expect(uri.queryParameters['week'], '2026-10-26');
    expect(uri.queryParameters['returnTo'], matrix);
  });

  testWidgets('next week moves the date by seven days', (tester) async {
    final router = await pump(tester);

    await tester.tap(find.byTooltip('Next week'));
    await tester.pumpAndSettle();

    final uri = Uri.parse(locationOf(router));
    expect(uri.queryParameters['date'], '2026-11-05');
    expect(uri.queryParameters['view'], 'matrix');
  });

  testWidgets('a Site Supervisor has no payroll handoff', (tester) async {
    await pump(tester, role: UserRole.siteSupervisor);

    expect(find.text('Review payroll for this week'), findsNothing);
  });

  testWidgets('an empty week offers nothing to open', (tester) async {
    when(() => repository.getAttendance(any())).thenAnswer(
      (_) async => Right<Failure, Paged<AttendanceRecord>>(pageOf(const [])),
    );

    await pump(tester);

    expect(find.text('No attendance for this week'), findsOneWidget);
  });

  testWidgets('a failed load offers a retry', (tester) async {
    when(
      () => repository.getAttendance(any()),
    ).thenAnswer((_) async => const Left(Failure.network()));

    await pump(tester);

    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('a scoped matrix names the filtered employee', (tester) async {
    await pump(tester, location: '$matrix&employeeId=e1');

    expect(
      find.text('This matrix is narrowed to Ravi Kumar.'),
      findsOneWidget,
    );
  });
}
