import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_request.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_result.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_list_query.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_quick_entry_draft.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_route_query.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_day_records_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_matrix_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_providers.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_quick_entry_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/record_attendance_bulk_controller.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/attendance_fixtures.dart';
import '../../helpers/attendance_mocks.dart';

void main() {
  late MockAttendanceRepository repository;
  late MockAttendanceLookupRepository lookups;

  final thursday = DateTime.utc(2026, 10, 29);

  setUpAll(registerAttendanceFallbacks);

  setUp(() {
    repository = MockAttendanceRepository();
    lookups = MockAttendanceLookupRepository();
    when(
      () => lookups.getWeekStartDay(),
    ).thenAnswer((_) async => const Right(DateTime.monday));
    when(() => repository.getAttendance(any())).thenAnswer(
      (_) async =>
          Right<Failure, Paged<AttendanceRecord>>(pageOf([sampleRecord()])),
    );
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

  const result = AttendanceBulkResult(
    created: 1,
    updated: 0,
    skipped: 1,
    records: [],
  );

  void stubBulk(Either<Failure, AttendanceBulkResult> outcome) => when(
    () => repository.recordAttendanceBulk(any()),
  ).thenAnswer((_) async => outcome);

  group('AttendanceMatrixController', () {
    test('goes from loading to the matrix of the business week', () async {
      final c = container();
      final provider = attendanceMatrixControllerProvider(
        AttendanceRouteQuery(
          date: thursday,
          view: AttendanceView.matrix,
          status: AttendanceStatus.absent,
          projectId: 'p1',
        ).scope,
      );
      keepAlive(c, provider);

      expect(c.read(provider).isLoading, isTrue);
      final matrix = await c.read(provider.future);

      expect(matrix.days.first, DateTime.utc(2026, 10, 26));
      expect(matrix.rows.single.employeeName, 'Ravi Kumar');
      final sent = verify(
        () => repository.getAttendance(captureAny()),
      ).captured.cast<AttendanceListQuery>().single;
      expect(sent.from, DateTime.utc(2026, 10, 26));
      expect(sent.to, DateTime.utc(2026, 11));
      expect(sent.projectId, 'p1');
      // The matrix shows every status.
      expect(sent.status, isNull);
    });

    test('goes from loading to the failure', () async {
      when(
        () => repository.getAttendance(any()),
      ).thenAnswer((_) async => const Left(Failure.network()));
      final c = container();
      final provider = attendanceMatrixControllerProvider(
        AttendanceRouteQuery(date: thursday, view: AttendanceView.matrix),
      );
      keepAlive(c, provider);

      await expectLater(
        c.read(provider.future),
        throwsA(isA<NetworkFailure>()),
      );
      expect(c.read(provider).error, isA<NetworkFailure>());
    });
  });

  test('AttendanceDayRecordsController reads one day', () async {
    final c = container();
    final provider = attendanceDayRecordsControllerProvider(thursday);
    keepAlive(c, provider);

    final set = await c.read(provider.future);

    expect(set.forEmployee('e1'), isNotNull);
    final sent = verify(
      () => repository.getAttendance(captureAny()),
    ).captured.cast<AttendanceListQuery>().single;
    expect(sent.from, thursday);
    expect(sent.to, thursday);
  });

  group('RecordAttendanceBulkController', () {
    final request = AttendanceBulkRequest(records: [sampleEntry()]);

    test('goes from idle through saving to the server result', () async {
      stubBulk(const Right(result));
      final c = container();
      final provider = recordAttendanceBulkControllerProvider(thursday);
      keepAlive(c, provider);
      final states = <AsyncValue<AttendanceBulkResult?>>[];
      c.listen(provider, (_, next) => states.add(next));

      await c.read(provider.notifier).submit(request);

      expect(states.first.isLoading, isTrue);
      expect(c.read(provider).value, result);
    });

    test('a saved batch refreshes the matrix', () async {
      stubBulk(const Right(result));
      final c = container();
      final matrix = attendanceMatrixControllerProvider(
        AttendanceRouteQuery(date: thursday, view: AttendanceView.matrix),
      );
      final bulk = recordAttendanceBulkControllerProvider(thursday);
      keepAlive(c, matrix);
      keepAlive(c, bulk);
      await c.read(matrix.future);
      clearInteractions(repository);

      await c.read(bulk.notifier).submit(request);
      await c.read(matrix.future);

      verify(() => repository.getAttendance(any())).called(1);
    });

    test('a payroll lock keeps the failure for the screen', () async {
      stubBulk(
        const Left(Failure.invalidState(message: 'Locked by payroll.')),
      );
      final c = container();
      final provider = recordAttendanceBulkControllerProvider(thursday);
      keepAlive(c, provider);

      await c.read(provider.notifier).submit(request);

      expect(c.read(provider).error, isA<InvalidStateFailure>());
    });
  });

  group('AttendanceQuickEntryController', () {
    late ProviderContainer c;
    final entry = attendanceQuickEntryControllerProvider(thursday);
    final bulk = recordAttendanceBulkControllerProvider(thursday);

    setUp(() {
      c = container();
      keepAlive(c, entry);
      keepAlive(c, bulk);
    });

    test('local problems stop the save before any call', () async {
      await c
          .read(entry.notifier)
          .submit(employeeOrder: const ['e1'], projectRequired: false);

      expect(
        c.read(entry).localErrors.keys,
        [AttendanceQuickEntryDraft.recordsKey],
      );
      verifyNever(() => repository.recordAttendanceBulk(any()));
    });

    test('validate shows local problems and sends nothing', () {
      final ok = c
          .read(entry.notifier)
          .validate(employeeOrder: const ['e1'], projectRequired: false);

      expect(ok, isFalse);
      expect(
        c.read(entry).localErrors.keys,
        [AttendanceQuickEntryDraft.recordsKey],
      );
      verifyNever(() => repository.recordAttendanceBulk(any()));
    });

    test('validate passes a sendable draft and clears old errors', () {
      final notifier = c.read(entry.notifier)
        ..validate(employeeOrder: const ['e1'], projectRequired: false)
        ..setStatus('e1', AttendanceStatus.fullDay);

      final ok = notifier.validate(
        employeeOrder: const ['e1'],
        projectRequired: false,
      );

      expect(ok, isTrue);
      expect(c.read(entry).localErrors, isEmpty);
    });

    test('sends the chosen rows and empties them once saved', () async {
      stubBulk(const Right(result));
      c.read(entry.notifier)
        ..setProject('p1')
        ..setStatus('e2', AttendanceStatus.halfDay)
        ..setOvertimeHours('e2', '2');
      final before = c.read(entry).generation;

      await c
          .read(entry.notifier)
          .submit(employeeOrder: const ['e1', 'e2'], projectRequired: true);

      final sent =
          verify(
                () => repository.recordAttendanceBulk(captureAny()),
              ).captured.single
              as AttendanceBulkRequest;
      expect(sent.records.single.employeeId, 'e2');
      expect(sent.records.single.workDate, thursday);
      expect(sent.records.single.overtimeHours, Decimal.fromInt(2));
      expect(sent.records.single.projectId, 'p1');
      expect(c.read(entry).draft.chosenCount, 0);
      expect(c.read(entry).draft.projectId, 'p1');
      expect(c.read(entry).generation, before + 1);
    });

    test('keeps the input and maps server row errors on failure', () async {
      stubBulk(
        const Left(
          Failure.validation(
            message: 'Invalid',
            fields: {
              'records[0].overtimeShifts': ['Enter 0 to 3 overtime shifts.'],
            },
          ),
        ),
      );
      c.read(entry.notifier).setStatus('e2', AttendanceStatus.fullDay);

      await c
          .read(entry.notifier)
          .submit(employeeOrder: const ['e1', 'e2'], projectRequired: false);

      final state = c.read(entry);
      expect(state.draft.chosenCount, 1);
      expect(state.sentEmployeeIds, ['e2']);
      expect(
        state.errors(const {
          'records[0].overtimeShifts': 'Enter 0 to 3 overtime shifts.',
        }),
        {
          AttendanceQuickEntryDraft.errorKey('e2', 'overtimeShifts'):
              'Enter 0 to 3 overtime shifts.',
        },
      );
      expect(c.read(bulk).error, isA<ValidationFailure>());
    });
  });
}
