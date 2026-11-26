import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_employee_option_model.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_project_option_model.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_record_model.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_request_model.dart';
import 'package:heavens_architecture/features/attendance/data/models/bulk_attendance_result_model.dart';
import 'package:heavens_architecture/features/attendance/data/models/business_week_model.dart';
import 'package:heavens_architecture/features/attendance/data/repositories/attendance_lookup_repository_impl.dart';
import 'package:heavens_architecture/features/attendance/data/repositories/attendance_repository_impl.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_request.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_list_query.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/attendance_fixtures.dart';
import '../../helpers/attendance_mocks.dart';

void main() {
  setUpAll(registerAttendanceFallbacks);

  ServerException serverError(String code, int status) =>
      ServerException('Server says no', code: code, statusCode: status);

  group('AttendanceRepositoryImpl', () {
    late MockAttendanceRemoteDataSource remote;
    late AttendanceRepositoryImpl repository;

    setUp(() {
      remote = MockAttendanceRemoteDataSource();
      repository = AttendanceRepositoryImpl(remote: remote);
    });

    test('getAttendance returns the mapped page', () async {
      when(() => remote.getAttendance(any())).thenAnswer(
        (_) async => pageOf([AttendanceRecordModel.fromJson(attendanceJson())]),
      );

      final result = await repository.getAttendance(
        const AttendanceListQuery(),
      );

      final page = result.getRight().toNullable()!;
      expect(page.items.single.status, AttendanceStatus.halfDay);
    });

    test('getAttendance returns NetworkFailure when offline', () async {
      when(
        () => remote.getAttendance(any()),
      ).thenThrow(const NetworkException('offline'));

      final result = await repository.getAttendance(
        const AttendanceListQuery(),
      );

      expect(result.getLeft().toNullable(), isA<NetworkFailure>());
    });

    test(
      'getAttendanceRecord returns NotFoundFailure outside the scope',
      () async {
        when(
          () => remote.getAttendanceRecord('a1'),
        ).thenThrow(serverError(ApiErrorCodes.notFound, 404));

        final result = await repository.getAttendanceRecord('a1');

        expect(result.getLeft().toNullable(), isA<NotFoundFailure>());
      },
    );

    test('recordAttendance sends the entry and returns the row', () async {
      when(() => remote.createAttendance(any())).thenAnswer(
        (_) async => AttendanceRecordModel.fromJson(attendanceJson()),
      );

      final result = await repository.recordAttendance(sampleEntry());

      expect(result.isRight(), isTrue);
      final sent =
          verify(() => remote.createAttendance(captureAny())).captured.single
              as AttendanceRequestModel;
      expect(sent, AttendanceRequestModel.fromEntry(sampleEntry()));
    });

    test('recordAttendance returns a DUPLICATE_RECORD conflict', () async {
      when(
        () => remote.createAttendance(any()),
      ).thenThrow(serverError(ApiErrorCodes.duplicateRecord, 409));

      final result = await repository.recordAttendance(sampleEntry());

      final failure = result.getLeft().toNullable()! as ConflictFailure;
      expect(failure.code, ApiErrorCodes.duplicateRecord);
    });

    test('recordAttendance returns PROJECT_CLOSED as invalid state', () async {
      when(
        () => remote.createAttendance(any()),
      ).thenThrow(serverError(ApiErrorCodes.projectClosed, 409));

      final result = await repository.recordAttendance(sampleEntry());

      final failure = result.getLeft().toNullable()! as InvalidStateFailure;
      expect(failure.code, ApiErrorCodes.projectClosed);
    });

    test('recordAttendance returns ForbiddenFailure for a row with no '
        'project from a Site Supervisor', () async {
      when(
        () => remote.createAttendance(any()),
      ).thenThrow(serverError(ApiErrorCodes.forbidden, 403));

      final result = await repository.recordAttendance(
        sampleEntry(projectId: null),
      );

      expect(result.getLeft().toNullable(), isA<ForbiddenFailure>());
    });

    test(
      'updateAttendance returns INVALID_STATE for a payroll-locked row',
      () async {
        when(
          () => remote.updateAttendance('a1', any()),
        ).thenThrow(serverError(ApiErrorCodes.invalidState, 409));

        final result = await repository.updateAttendance(sampleChange());

        expect(result.getLeft().toNullable(), isA<InvalidStateFailure>());
      },
    );

    test('updateAttendance returns the saved row', () async {
      when(() => remote.updateAttendance('a1', any())).thenAnswer(
        (_) async => AttendanceRecordModel.fromJson(attendanceJson()),
      );

      final result = await repository.updateAttendance(sampleChange());

      expect(result.isRight(), isTrue);
    });

    test('recordAttendanceBulk returns the counts', () async {
      when(() => remote.bulkAttendance(any())).thenAnswer(
        (_) async => BulkAttendanceResultModel.fromJson({
          'created': 2,
          'updated': 0,
          'skipped': 1,
          'records': [attendanceJson()],
        }),
      );

      final result = await repository.recordAttendanceBulk(
        AttendanceBulkRequest(records: [sampleEntry()]),
      );

      expect(result.getRight().toNullable()!.created, 2);
    });

    test(
      'recordAttendanceBulk returns ValidationFailure with row keys',
      () async {
        when(() => remote.bulkAttendance(any())).thenThrow(
          const ServerException(
            'Invalid',
            code: ApiErrorCodes.validation,
            statusCode: 400,
            fields: {
              'records[0].overtimeHours': ['Too many'],
            },
          ),
        );

        final result = await repository.recordAttendanceBulk(
          AttendanceBulkRequest(records: [sampleEntry()]),
        );

        final failure = result.getLeft().toNullable()! as ValidationFailure;
        expect(failure.fields.keys, ['records[0].overtimeHours']);
      },
    );
  });

  group('AttendanceLookupRepositoryImpl', () {
    late MockAttendanceLookupRemoteDataSource remote;
    late AttendanceLookupRepositoryImpl repository;

    setUp(() {
      remote = MockAttendanceLookupRemoteDataSource();
      repository = AttendanceLookupRepositoryImpl(remote: remote);
    });

    test('getActiveEmployees maps the options', () async {
      when(() => remote.getActiveEmployees()).thenAnswer(
        (_) async => const [
          AttendanceEmployeeOptionModel(
            id: 'e1',
            fullName: 'Ravi Kumar',
            role: 'Mason',
          ),
        ],
      );

      final result = await repository.getActiveEmployees();

      expect(result.getRight().toNullable()!.single.fullName, 'Ravi Kumar');
    });

    test('getProjects maps the options', () async {
      when(() => remote.getProjects()).thenAnswer(
        (_) async => const [
          AttendanceProjectOptionModel(
            id: 'p1',
            name: 'Greenfield',
            status: 'OnHold',
            clientName: null,
          ),
        ],
      );

      final result = await repository.getProjects();

      expect(result.getRight().toNullable()!.single.name, 'Greenfield');
    });

    test('getWeekStartDay returns the weekday', () async {
      when(
        () => remote.getBusinessWeek(),
      ).thenAnswer(
        (_) async => const BusinessWeekModel(weekStartsOn: 'Monday'),
      );

      final result = await repository.getWeekStartDay();

      expect(result.getRight().toNullable(), DateTime.monday);
    });

    test('getWeekStartDay returns NetworkFailure when offline', () async {
      when(
        () => remote.getBusinessWeek(),
      ).thenThrow(const NetworkException('offline'));

      final result = await repository.getWeekStartDay();

      expect(result.getLeft().toNullable(), isA<NetworkFailure>());
    });
  });
}
