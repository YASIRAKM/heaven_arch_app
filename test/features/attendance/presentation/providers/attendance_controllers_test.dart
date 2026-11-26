import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_employee_option.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_list_query.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_period.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_project_option.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_route_query.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_counts_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_detail_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_form_options_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_period_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_providers.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_register_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_save_outcome.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/save_attendance_controller.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/attendance_fixtures.dart';
import '../../helpers/attendance_mocks.dart';

void main() {
  late MockAttendanceRepository repository;
  late MockAttendanceLookupRepository lookups;

  setUpAll(registerAttendanceFallbacks);

  setUp(() {
    repository = MockAttendanceRepository();
    lookups = MockAttendanceLookupRepository();
    when(
      () => lookups.getWeekStartDay(),
    ).thenAnswer((_) async => const Right(DateTime.monday));
  });

  ProviderContainer container() => ProviderContainer.test(
    overrides: [
      attendanceRepositoryProvider.overrideWithValue(repository),
      attendanceLookupRepositoryProvider.overrideWithValue(lookups),
    ],
  );

  // Auto-dispose providers stay alive only while listened to.
  void keepAlive(ProviderContainer c, ProviderListenable<Object?> provider) {
    final sub = c.listen(provider, (_, _) {});
    addTearDown(sub.close);
  }

  void stubList(Paged<AttendanceRecord> page) => when(
    () => repository.getAttendance(any()),
  ).thenAnswer((_) async => Right<Failure, Paged<AttendanceRecord>>(page));

  final thursday = DateTime.utc(2026, 10, 29);

  group('AttendancePeriodController', () {
    test('a day view covers that day without asking the server', () async {
      final c = container();
      final provider = attendancePeriodControllerProvider(
        AttendanceView.day,
        thursday,
      );
      keepAlive(c, provider);

      expect(await c.read(provider.future), AttendancePeriod.day(thursday));
      verifyNever(() => lookups.getWeekStartDay());
    });

    test('a week view uses the business week start', () async {
      when(
        () => lookups.getWeekStartDay(),
      ).thenAnswer((_) async => const Right(DateTime.sunday));
      final c = container();
      final provider = attendancePeriodControllerProvider(
        AttendanceView.week,
        thursday,
      );
      keepAlive(c, provider);

      final period = await c.read(provider.future);

      expect(period.from, DateTime.utc(2026, 10, 25));
      expect(period.to, DateTime.utc(2026, 10, 31));
    });

    test('a week view fails when the business settings fail', () async {
      when(
        () => lookups.getWeekStartDay(),
      ).thenAnswer((_) async => const Left(Failure.network()));
      final c = container();
      final provider = attendancePeriodControllerProvider(
        AttendanceView.week,
        thursday,
      );
      keepAlive(c, provider);

      await expectLater(
        c.read(provider.future),
        throwsA(isA<NetworkFailure>()),
      );
    });
  });

  group('AttendanceRegisterController', () {
    final query = AttendanceRouteQuery(
      date: thursday,
      view: AttendanceView.week,
      employeeId: 'e1',
    );

    test('goes from loading to the page for the resolved week', () async {
      final page = pageOf([sampleRecord()]);
      stubList(page);
      final c = container();
      keepAlive(c, attendanceRegisterControllerProvider(query));

      expect(
        c.read(attendanceRegisterControllerProvider(query)).isLoading,
        isTrue,
      );
      final result = await c.read(
        attendanceRegisterControllerProvider(query).future,
      );

      expect(result, page);
      final sent =
          verify(() => repository.getAttendance(captureAny())).captured.single
              as AttendanceListQuery;
      expect(sent.from, DateTime.utc(2026, 10, 26));
      expect(sent.to, DateTime.utc(2026, 11));
      expect(sent.employeeId, 'e1');
    });

    test('goes from loading to the failure', () async {
      when(() => repository.getAttendance(any())).thenAnswer(
        (_) async => const Left(Failure.forbidden(message: 'No.')),
      );
      final c = container();
      keepAlive(c, attendanceRegisterControllerProvider(query));

      await expectLater(
        c.read(attendanceRegisterControllerProvider(query).future),
        throwsA(isA<ForbiddenFailure>()),
      );
    });
  });

  test('AttendanceCountsController counts each status for the scope', () async {
    when(() => repository.getAttendance(any())).thenAnswer(
      (_) async => Right<Failure, Paged<AttendanceRecord>>(
        pageOf(const [], totalCount: 2),
      ),
    );
    final scope = AttendanceRouteQuery(date: thursday);
    final c = container();
    keepAlive(c, attendanceCountsControllerProvider(scope));

    final counts = await c.read(
      attendanceCountsControllerProvider(scope).future,
    );

    expect(counts.total, 8);
    verify(() => repository.getAttendance(any())).called(4);
  });

  group('AttendanceDetailController', () {
    test('loads the row from the id', () async {
      final record = sampleRecord();
      when(
        () => repository.getAttendanceRecord('a1'),
      ).thenAnswer((_) async => Right<Failure, AttendanceRecord>(record));
      final c = container();
      keepAlive(c, attendanceDetailControllerProvider('a1'));

      expect(
        await c.read(attendanceDetailControllerProvider('a1').future),
        record,
      );
    });

    test('surfaces not found', () async {
      when(() => repository.getAttendanceRecord('a1')).thenAnswer(
        (_) async => const Left(Failure.notFound(message: 'Not found')),
      );
      final c = container();
      keepAlive(c, attendanceDetailControllerProvider('a1'));

      await expectLater(
        c.read(attendanceDetailControllerProvider('a1').future),
        throwsA(isA<NotFoundFailure>()),
      );
    });
  });

  group('form options', () {
    test('employees load from the lookup repository', () async {
      when(() => lookups.getActiveEmployees()).thenAnswer(
        (_) async => const Right<Failure, List<AttendanceEmployeeOption>>(
          sampleEmployees,
        ),
      );
      final c = container();
      keepAlive(c, attendanceEmployeeOptionsControllerProvider);

      expect(
        await c.read(attendanceEmployeeOptionsControllerProvider.future),
        sampleEmployees,
      );
    });

    test('projects fail with the lookup failure', () async {
      when(() => lookups.getProjects()).thenAnswer(
        (_) async => const Left<Failure, List<AttendanceProjectOption>>(
          Failure.network(),
        ),
      );
      final c = container();
      keepAlive(c, attendanceProjectOptionsControllerProvider);

      await expectLater(
        c.read(attendanceProjectOptionsControllerProvider.future),
        throwsA(isA<NetworkFailure>()),
      );
    });
  });

  group('SaveAttendanceController', () {
    test('create reports the saved row', () async {
      final record = sampleRecord();
      when(
        () => repository.recordAttendance(any()),
      ).thenAnswer((_) async => Right<Failure, AttendanceRecord>(record));
      final c = container();
      keepAlive(c, saveAttendanceControllerProvider);

      final pending = c
          .read(saveAttendanceControllerProvider.notifier)
          .create(sampleEntry());
      expect(c.read(saveAttendanceControllerProvider).isLoading, isTrue);
      await pending;

      final outcome = c.read(saveAttendanceControllerProvider).value;
      expect(outcome, isA<AttendanceSaved>());
      expect((outcome! as AttendanceSaved).record, record);
    });

    test('a saved row refreshes the register', () async {
      when(() => repository.recordAttendance(any())).thenAnswer(
        (_) async => Right<Failure, AttendanceRecord>(sampleRecord()),
      );
      stubList(pageOf([sampleRecord()]));
      final query = AttendanceRouteQuery(date: thursday);
      final c = container();
      keepAlive(c, saveAttendanceControllerProvider);
      keepAlive(c, attendanceRegisterControllerProvider(query));
      await c.read(attendanceRegisterControllerProvider(query).future);

      await c
          .read(saveAttendanceControllerProvider.notifier)
          .create(sampleEntry());
      await c.read(attendanceRegisterControllerProvider(query).future);

      verify(() => repository.getAttendance(any())).called(2);
    });

    test('a duplicate points to the existing row', () async {
      when(() => repository.recordAttendance(any())).thenAnswer(
        (_) async => const Left(
          Failure.conflict(
            message: 'Attendance already exists.',
            code: ApiErrorCodes.duplicateRecord,
          ),
        ),
      );
      stubList(pageOf([sampleRecord(id: 'existing')]));
      final c = container();
      keepAlive(c, saveAttendanceControllerProvider);

      await c
          .read(saveAttendanceControllerProvider.notifier)
          .create(sampleEntry());

      final outcome =
          c.read(saveAttendanceControllerProvider).value!
              as AttendanceAlreadyRecorded;
      expect(outcome.existingId, 'existing');
      expect(outcome.message, 'Attendance already exists.');
    });

    test('a duplicate that cannot be found keeps the conflict', () async {
      const failure = Failure.conflict(
        message: 'Attendance already exists.',
        code: ApiErrorCodes.duplicateRecord,
      );
      when(
        () => repository.recordAttendance(any()),
      ).thenAnswer((_) async => const Left(failure));
      stubList(pageOf(const []));
      final c = container();
      keepAlive(c, saveAttendanceControllerProvider);

      await c
          .read(saveAttendanceControllerProvider.notifier)
          .create(sampleEntry());

      expect(c.read(saveAttendanceControllerProvider).error, failure);
    });

    test('a payroll-locked edit keeps the failure for the form', () async {
      const failure = Failure.invalidState(
        message: 'Part of an approved payroll run.',
        code: ApiErrorCodes.invalidState,
      );
      when(
        () => repository.updateAttendance(any()),
      ).thenAnswer((_) async => const Left(failure));
      final c = container();
      keepAlive(c, saveAttendanceControllerProvider);

      await c
          .read(saveAttendanceControllerProvider.notifier)
          .edit(sampleChange());

      expect(c.read(saveAttendanceControllerProvider).error, failure);
    });

    test('an edit reports the saved row', () async {
      when(() => repository.updateAttendance(any())).thenAnswer(
        (_) async => Right<Failure, AttendanceRecord>(sampleRecord()),
      );
      final c = container();
      keepAlive(c, saveAttendanceControllerProvider);

      await c
          .read(saveAttendanceControllerProvider.notifier)
          .edit(sampleChange());

      expect(
        c.read(saveAttendanceControllerProvider).value,
        isA<AttendanceSaved>(),
      );
    });
  });
}
