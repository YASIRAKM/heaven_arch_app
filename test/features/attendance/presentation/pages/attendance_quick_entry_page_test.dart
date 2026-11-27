import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_request.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_result.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_employee_option.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_project_option.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/attendance_fixtures.dart';
import '../../helpers/attendance_mocks.dart';
import '../../helpers/attendance_router.dart';

void main() {
  late MockAttendanceRepository repository;
  late MockAttendanceLookupRepository lookups;

  const entry = '/operations/attendance?date=2026-10-29&view=entry';

  const crew = [
    AttendanceEmployeeOption(id: 'e1', fullName: 'Ravi Kumar', role: 'Mason'),
    AttendanceEmployeeOption(id: 'e2', fullName: 'Imran Khan'),
  ];

  setUpAll(registerAttendanceFallbacks);

  setUp(() {
    repository = MockAttendanceRepository();
    lookups = MockAttendanceLookupRepository();
    // Ravi already has a row for the day.
    when(() => repository.getAttendance(any())).thenAnswer(
      (_) async =>
          Right<Failure, Paged<AttendanceRecord>>(pageOf([sampleRecord()])),
    );
    when(
      () => lookups.getWeekStartDay(),
    ).thenAnswer((_) async => const Right(DateTime.monday));
    when(() => lookups.getActiveEmployees()).thenAnswer(
      (_) async => const Right<Failure, List<AttendanceEmployeeOption>>(crew),
    );
    when(() => lookups.getProjects()).thenAnswer(
      (_) async =>
          const Right<Failure, List<AttendanceProjectOption>>(sampleProjects),
    );
  });

  Future<GoRouter> pump(
    WidgetTester tester, {
    String location = entry,
    UserRole? role = UserRole.owner,
    Size size = const Size(1280, 1000),
  }) => pumpAttendanceRoutes(
    tester,
    location: location,
    repository: repository,
    lookups: lookups,
    role: role,
    size: size,
  );

  Finder chip(String label) => find.widgetWithText(ChoiceChip, label);

  for (final size in const [Size(400, 900), Size(800, 900), Size(1280, 900)]) {
    testWidgets('shows quick entry at ${size.width.toInt()} wide', (
      tester,
    ) async {
      await pump(tester, size: size);

      expect(find.text('Day · 29 Oct 2026'), findsOneWidget);
      expect(find.text('Save attendance'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Imran Khan'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Imran Khan'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('shows the row already recorded for the day', (tester) async {
    await pump(tester);

    expect(
      find.text('Already recorded: Full day · Greenfield Residence'),
      findsOneWidget,
    );
  });

  testWidgets('the quick entry tab goes into the URL', (tester) async {
    final router = await pump(
      tester,
      location: '/operations/attendance?date=2026-10-29',
    );

    await tester.tap(find.text('Quick entry'));
    await tester.pumpAndSettle();

    final uri = Uri.parse(locationOf(router));
    expect(uri.queryParameters['view'], 'entry');
    expect(uri.queryParameters['date'], '2026-10-29');
  });

  testWidgets('offers Review payroll handoff for Owner', (tester) async {
    final router = await pump(tester);

    expect(find.text('Review payroll'), findsOneWidget);
    await tester.tap(find.text('Review payroll'));
    await tester.pumpAndSettle();

    final uri = Uri.parse(locationOf(router));
    expect(uri.path, '/money/payroll');
    expect(uri.queryParameters['week'], '2026-10-29');
  });

  testWidgets('saves only the chosen rows and shows the server counts', (
    tester,
  ) async {
    when(() => repository.recordAttendanceBulk(any())).thenAnswer(
      (_) async => const Right(
        AttendanceBulkResult(created: 1, updated: 0, skipped: 0, records: []),
      ),
    );
    await pump(tester);

    await tester.tap(chip('Half day').last);
    await tester.pump();
    await tester.tap(find.text('Save attendance'));
    await tester.pumpAndSettle();

    final sent =
        verify(
              () => repository.recordAttendanceBulk(captureAny()),
            ).captured.single
            as AttendanceBulkRequest;
    expect(sent.records.single.employeeId, 'e2');
    expect(sent.records.single.status, AttendanceStatus.halfDay);
    expect(sent.records.single.workDate, DateTime.utc(2026, 10, 29));
    expect(sent.overwriteExisting, isFalse);
    expect(find.textContaining('1 recorded, 0 replaced'), findsOneWidget);
  });

  testWidgets('Ctrl+S saves', (tester) async {
    when(() => repository.recordAttendanceBulk(any())).thenAnswer(
      (_) async => const Right(
        AttendanceBulkResult(created: 1, updated: 0, skipped: 0, records: []),
      ),
    );
    await pump(tester);
    await tester.tap(chip('Full day').first);
    await tester.pump();
    // Focus inside the form, as a keyboard user would be.
    await tester.tap(find.widgetWithText(TextField, 'OT hours').first);
    await tester.pump();

    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyS);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pumpAndSettle();

    verify(() => repository.recordAttendanceBulk(any())).called(1);
  });

  testWidgets('a Site Supervisor must choose a project first', (tester) async {
    await pump(tester, role: UserRole.siteSupervisor);

    await tester.tap(chip('Full day').first);
    await tester.pump();
    await tester.tap(find.text('Save attendance'));
    await tester.pumpAndSettle();

    expect(find.text('Choose a project for these rows.'), findsOneWidget);
    verifyNever(() => repository.recordAttendanceBulk(any()));
  });

  testWidgets('a payroll lock is shown and the input kept', (tester) async {
    when(() => repository.recordAttendanceBulk(any())).thenAnswer(
      (_) async => const Left(
        Failure.invalidState(
          message: 'This attendance is part of an approved payroll run.',
        ),
      ),
    );
    await pump(tester);

    await tester.tap(chip('Leave').last);
    await tester.pump();
    await tester.tap(find.text('Save attendance'));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('part of an approved payroll run'),
      findsOneWidget,
    );
    expect(tester.widget<ChoiceChip>(chip('Leave').last).selected, isTrue);
  });

  group('replacing recorded rows', () {
    void stubSaved() =>
        when(() => repository.recordAttendanceBulk(any())).thenAnswer(
          (_) async => const Right(
            AttendanceBulkResult(
              created: 0,
              updated: 1,
              skipped: 0,
              records: [],
            ),
          ),
        );

    Future<void> turnOnReplace(WidgetTester tester) async {
      await tester.tap(find.byType(SwitchListTile));
      await tester.pump();
    }

    testWidgets('the switch says what a replace overwrites', (tester) async {
      await pump(tester);

      expect(
        find.textContaining('loses its note', findRichText: true),
        findsOneWidget,
      );
      expect(
        find.textContaining('which project is charged', findRichText: true),
        findsOneWidget,
      );
    });

    testWidgets('"Mark everyone" leaves recorded employees unchanged', (
      tester,
    ) async {
      stubSaved();
      await pump(tester);
      await turnOnReplace(tester);

      await tester.tap(find.text('Mark everyone full day'));
      await tester.pump();
      await tester.tap(find.text('Save attendance'));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsNothing);
      final sent =
          verify(
                () => repository.recordAttendanceBulk(captureAny()),
              ).captured.single
              as AttendanceBulkRequest;
      expect(sent.records.map((r) => r.employeeId), ['e2']);
    });

    testWidgets('names the replaced row and cancelling sends nothing', (
      tester,
    ) async {
      await pump(tester);
      await turnOnReplace(tester);
      await tester.tap(chip('Half day').first);
      await tester.pump();

      await tester.tap(find.text('Save attendance'));
      await tester.pumpAndSettle();

      expect(find.text('Replace 1 recorded row?'), findsOneWidget);
      expect(
        find.text(
          'Ravi Kumar: now Full day · Greenfield Residence · '
          'overtime 1.5 hours',
        ),
        findsOneWidget,
      );
      expect(find.textContaining('Its note is erased.'), findsOneWidget);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      verifyNever(() => repository.recordAttendanceBulk(any()));
      expect(
        tester.widget<ChoiceChip>(chip('Half day').first).selected,
        isTrue,
      );
    });

    testWidgets('confirming replaces the row', (tester) async {
      stubSaved();
      await pump(tester);
      await turnOnReplace(tester);
      await tester.tap(chip('Half day').first);
      await tester.pump();

      await tester.tap(find.text('Save attendance'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Replace and save'));
      await tester.pumpAndSettle();

      final sent =
          verify(
                () => repository.recordAttendanceBulk(captureAny()),
              ).captured.single
              as AttendanceBulkRequest;
      expect(sent.overwriteExisting, isTrue);
      expect(sent.records.single.employeeId, 'e1');
      expect(sent.records.single.status, AttendanceStatus.halfDay);
    });

    testWidgets('local problems are shown before any question', (
      tester,
    ) async {
      await pump(tester);
      await turnOnReplace(tester);

      await tester.tap(find.text('Save attendance'));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsNothing);
      expect(
        find.text('Choose a status for at least one employee.'),
        findsOneWidget,
      );
    });
  });

  testWidgets('a Viewer is told quick entry is not available', (
    tester,
  ) async {
    await pump(tester, role: UserRole.viewer);

    expect(find.text('Quick entry is not available'), findsOneWidget);
    verifyNever(() => lookups.getActiveEmployees());
  });
}
