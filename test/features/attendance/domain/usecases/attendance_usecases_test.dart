import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_request.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_result.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_employee_option.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_list_query.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_project_option.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status_counts.dart';
import 'package:heavens_architecture/features/attendance/domain/usecases/count_attendance_by_status.dart';
import 'package:heavens_architecture/features/attendance/domain/usecases/find_existing_attendance.dart';
import 'package:heavens_architecture/features/attendance/domain/usecases/get_attendance.dart';
import 'package:heavens_architecture/features/attendance/domain/usecases/get_attendance_employees.dart';
import 'package:heavens_architecture/features/attendance/domain/usecases/get_attendance_projects.dart';
import 'package:heavens_architecture/features/attendance/domain/usecases/get_attendance_record.dart';
import 'package:heavens_architecture/features/attendance/domain/usecases/get_week_start_day.dart';
import 'package:heavens_architecture/features/attendance/domain/usecases/record_attendance.dart';
import 'package:heavens_architecture/features/attendance/domain/usecases/record_attendance_bulk.dart';
import 'package:heavens_architecture/features/attendance/domain/usecases/update_attendance.dart';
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
  });

  const offline = Failure.network();

  group('GetAttendance', () {
    test('returns the repository page unchanged', () async {
      final page = pageOf([sampleRecord()]);
      when(
        () => repository.getAttendance(any()),
      ).thenAnswer((_) async => Right<Failure, Paged<AttendanceRecord>>(page));

      final result = await GetAttendance(
        repository,
      )(const AttendanceListQuery());

      expect(result, Right<Failure, Paged<AttendanceRecord>>(page));
    });

    test('returns the repository failure unchanged', () async {
      when(
        () => repository.getAttendance(any()),
      ).thenAnswer((_) async => const Left(offline));

      final result = await GetAttendance(
        repository,
      )(const AttendanceListQuery());

      expect(result, const Left<Failure, Paged<AttendanceRecord>>(offline));
    });
  });

  test('GetAttendanceRecord returns the repository row unchanged', () async {
    final record = sampleRecord();
    when(
      () => repository.getAttendanceRecord('a1'),
    ).thenAnswer((_) async => Right<Failure, AttendanceRecord>(record));

    final result = await GetAttendanceRecord(repository)('a1');

    expect(result, Right<Failure, AttendanceRecord>(record));
  });

  group('RecordAttendance', () {
    test('sends a valid entry', () async {
      final record = sampleRecord();
      when(
        () => repository.recordAttendance(any()),
      ).thenAnswer((_) async => Right<Failure, AttendanceRecord>(record));

      final result = await RecordAttendance(repository)(sampleEntry());

      expect(result, Right<Failure, AttendanceRecord>(record));
      verify(() => repository.recordAttendance(sampleEntry())).called(1);
    });

    test('refuses more than 24 overtime hours before any call', () async {
      final result = await RecordAttendance(
        repository,
      )(sampleEntry(overtimeHours: Decimal.fromInt(25)));

      final failure = result.getLeft().toNullable()! as ValidationFailure;
      expect(failure.fields.keys, ['overtimeHours']);
      verifyNever(() => repository.recordAttendance(any()));
    });

    test('refuses an entry without an employee', () async {
      final result = await RecordAttendance(
        repository,
      )(sampleEntry(employeeId: ''));

      final failure = result.getLeft().toNullable()! as ValidationFailure;
      expect(failure.fields.keys, ['employeeId']);
    });
  });

  group('UpdateAttendance', () {
    test('sends a valid change', () async {
      final record = sampleRecord();
      when(
        () => repository.updateAttendance(any()),
      ).thenAnswer((_) async => Right<Failure, AttendanceRecord>(record));

      final result = await UpdateAttendance(repository)(sampleChange());

      expect(result, Right<Failure, AttendanceRecord>(record));
    });

    test('refuses an unknown status', () async {
      final result = await UpdateAttendance(
        repository,
      )(sampleChange(status: AttendanceStatus.unknown));

      expect(result.getLeft().toNullable(), isA<ValidationFailure>());
      verifyNever(() => repository.updateAttendance(any()));
    });
  });

  group('RecordAttendanceBulk', () {
    test('sends a valid request', () async {
      const outcome = AttendanceBulkResult(
        created: 1,
        updated: 0,
        skipped: 0,
        records: [],
      );
      when(
        () => repository.recordAttendanceBulk(any()),
      ).thenAnswer((_) async => const Right(outcome));

      final result = await RecordAttendanceBulk(
        repository,
      )(AttendanceBulkRequest(records: [sampleEntry()]));

      expect(result, const Right<Failure, AttendanceBulkResult>(outcome));
    });

    test('refuses an empty request', () async {
      final result = await RecordAttendanceBulk(
        repository,
      )(const AttendanceBulkRequest(records: []));

      final failure = result.getLeft().toNullable()! as ValidationFailure;
      expect(failure.fields.keys, ['records']);
    });
  });

  group('CountAttendanceByStatus', () {
    test('counts each recordable status from the paging totals', () async {
      final totals = {
        AttendanceStatus.fullDay: 39,
        AttendanceStatus.halfDay: 3,
        AttendanceStatus.absent: 2,
        AttendanceStatus.leave: 1,
      };
      when(() => repository.getAttendance(any())).thenAnswer((
        invocation,
      ) async {
        final query =
            invocation.positionalArguments.single as AttendanceListQuery;
        return Right<Failure, Paged<AttendanceRecord>>(
          pageOf(const [], totalCount: totals[query.status]!),
        );
      });

      final result = await CountAttendanceByStatus(repository)(
        AttendanceListQuery(
          from: DateTime.utc(2026, 10, 29),
          to: DateTime.utc(2026, 10, 29),
          status: AttendanceStatus.leave,
          page: 4,
        ),
      );

      expect(
        result,
        const Right<Failure, AttendanceStatusCounts>(
          AttendanceStatusCounts(fullDay: 39, halfDay: 3, absent: 2, leave: 1),
        ),
      );
      final sent = verify(
        () => repository.getAttendance(captureAny()),
      ).captured.cast<AttendanceListQuery>();
      expect(sent.map((q) => q.pageSize).toSet(), {1});
      expect(sent.map((q) => q.page).toSet(), {1});
      expect(sent.map((q) => q.from).toSet(), {DateTime.utc(2026, 10, 29)});
    });

    test('returns the first failure', () async {
      when(
        () => repository.getAttendance(any()),
      ).thenAnswer((_) async => const Left(offline));

      final result = await CountAttendanceByStatus(
        repository,
      )(const AttendanceListQuery());

      expect(result, const Left<Failure, AttendanceStatusCounts>(offline));
    });
  });

  group('FindExistingAttendance', () {
    test('looks up the employee on that one date', () async {
      final record = sampleRecord();
      when(() => repository.getAttendance(any())).thenAnswer(
        (_) async => Right<Failure, Paged<AttendanceRecord>>(pageOf([record])),
      );

      final result = await FindExistingAttendance(repository)(sampleEntry());

      expect(result, Right<Failure, AttendanceRecord?>(record));
      final sent =
          verify(() => repository.getAttendance(captureAny())).captured.single
              as AttendanceListQuery;
      expect(sent.employeeId, 'e1');
      expect(sent.from, DateTime.utc(2026, 10, 29));
      expect(sent.to, DateTime.utc(2026, 10, 29));
    });

    test('returns null when there is no row', () async {
      when(() => repository.getAttendance(any())).thenAnswer(
        (_) async => Right<Failure, Paged<AttendanceRecord>>(pageOf(const [])),
      );

      final result = await FindExistingAttendance(repository)(sampleEntry());

      expect(result, const Right<Failure, AttendanceRecord?>(null));
    });
  });

  group('lookups', () {
    test(
      'GetAttendanceEmployees returns the repository list unchanged',
      () async {
        when(() => lookups.getActiveEmployees()).thenAnswer(
          (_) async => const Right<Failure, List<AttendanceEmployeeOption>>(
            sampleEmployees,
          ),
        );

        final result = await GetAttendanceEmployees(lookups)(const NoParams());

        expect(result.getRight().toNullable(), sampleEmployees);
      },
    );

    test('GetAttendanceProjects leaves out closed projects', () async {
      when(() => lookups.getProjects()).thenAnswer(
        (_) async => const Right<Failure, List<AttendanceProjectOption>>([
          ...sampleProjects,
          AttendanceProjectOption(
            id: 'p9',
            name: 'Settled villa',
            status: ProjectOptionStatus.closed,
          ),
        ]),
      );

      final result = await GetAttendanceProjects(lookups)(const NoParams());

      expect(result.getRight().toNullable(), sampleProjects);
    });

    test('GetWeekStartDay returns the repository value unchanged', () async {
      when(
        () => lookups.getWeekStartDay(),
      ).thenAnswer((_) async => const Right(DateTime.sunday));

      final result = await GetWeekStartDay(lookups)(const NoParams());

      expect(result, const Right<Failure, int>(DateTime.sunday));
    });
  });
}
