import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/attendance_fixtures.dart';
import '../../helpers/attendance_mocks.dart';
import '../../helpers/attendance_router.dart';

void main() {
  late MockAttendanceRepository repository;
  late MockAttendanceLookupRepository lookups;

  setUpAll(registerAttendanceFallbacks);

  setUp(() {
    repository = MockAttendanceRepository();
    lookups = MockAttendanceLookupRepository();
    when(
      () => repository.getAttendanceRecord('a1'),
    ).thenAnswer((_) async => Right<Failure, AttendanceRecord>(sampleRecord()));
    when(() => repository.getAttendance(any())).thenAnswer(
      (_) async =>
          Right<Failure, Paged<AttendanceRecord>>(pageOf([sampleRecord()])),
    );
    when(
      () => lookups.getWeekStartDay(),
    ).thenAnswer((_) async => const Right(DateTime.monday));
  });

  for (final size in const [Size(400, 900), Size(1280, 900)]) {
    testWidgets('a deep link shows the row at ${size.width.toInt()} wide', (
      tester,
    ) async {
      await pumpAttendanceRoutes(
        tester,
        location: '/operations/attendance/a1',
        repository: repository,
        lookups: lookups,
        size: size,
      );

      expect(find.text('Ravi Kumar'), findsWidgets);
      expect(find.text('Overtime & allocation'), findsOneWidget);
      expect(find.text('Greenfield Residence'), findsWidgets);
      expect(tester.takeException(), isNull);
      verify(() => repository.getAttendanceRecord('a1')).called(1);
    });
  }

  testWidgets('an unknown or unassigned row shows not found with a way back', (
    tester,
  ) async {
    when(() => repository.getAttendanceRecord('missing')).thenAnswer(
      (_) async => const Left(Failure.notFound(message: 'Not found.')),
    );
    final router = await pumpAttendanceRoutes(
      tester,
      location: '/operations/attendance/missing',
      repository: repository,
      lookups: lookups,
    );

    expect(find.text("Not found, or you don't have access."), findsOneWidget);
    await tester.tap(find.text('Back to Attendance'));
    await tester.pumpAndSettle();

    expect(Uri.parse(locationOf(router)).path, '/operations/attendance');
  });

  testWidgets('Open employee hands off with a way back', (tester) async {
    final router = await pumpAttendanceRoutes(
      tester,
      location: '/operations/attendance/a1',
      repository: repository,
      lookups: lookups,
    );

    await tester.tap(find.text('Open employee'));
    await tester.pumpAndSettle();

    final uri = Uri.parse(locationOf(router));
    expect(uri.path, '/operations/people/e1');
    expect(uri.queryParameters['returnTo'], '/operations/attendance/a1');
    expect(find.text('Employee e1'), findsOneWidget);
  });

  testWidgets('a Viewer sees no edit action', (tester) async {
    await pumpAttendanceRoutes(
      tester,
      location: '/operations/attendance/a1',
      repository: repository,
      lookups: lookups,
      role: UserRole.viewer,
    );

    expect(find.text('Edit attendance'), findsNothing);
  });

  testWidgets('a Site Supervisor can edit', (tester) async {
    await pumpAttendanceRoutes(
      tester,
      location: '/operations/attendance/a1',
      repository: repository,
      lookups: lookups,
      role: UserRole.siteSupervisor,
    );

    expect(find.text('Edit attendance'), findsOneWidget);
  });
}
