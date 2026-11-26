import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/features/attendance/data/datasources/attendance_lookup_remote_data_source.dart';
import 'package:heavens_architecture/features/attendance/data/datasources/attendance_remote_data_source.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_request_model.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_update_request_model.dart';
import 'package:heavens_architecture/features/attendance/data/models/bulk_attendance_request_model.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_request.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_list_query.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/mocks.dart';
import '../../fixtures/attendance_fixtures.dart';

void main() {
  late MockApiClient api;

  setUp(() => api = MockApiClient());

  Map<String, dynamic> capturedQuery(String path) =>
      verify(
            () => api.get<Object>(
              path,
              queryParameters: captureAny(named: 'queryParameters'),
            ),
          ).captured.single
          as Map<String, dynamic>;

  group('AttendanceRemoteDataSourceImpl', () {
    late AttendanceRemoteDataSourceImpl source;

    setUp(() => source = AttendanceRemoteDataSourceImpl(api));

    test('getAttendance sends date-only range, scope and status', () async {
      when(
        () => api.get<Object>(
          'attendance',
          queryParameters: any(named: 'queryParameters'),
        ),
      ).thenAnswer((_) async => pagedEnvelope([attendanceJson()]));

      final page = await source.getAttendance(
        AttendanceListQuery(
          from: DateTime.utc(2026, 10, 26),
          to: DateTime.utc(2026, 11),
          employeeId: 'e1',
          projectId: 'p1',
          status: AttendanceStatus.halfDay,
        ),
      );

      expect(page.items.single.status, 'HalfDay');
      expect(capturedQuery('attendance'), {
        'page': 1,
        'pageSize': 25,
        'from': '2026-10-26',
        'to': '2026-11-01',
        'employeeId': 'e1',
        'projectId': 'p1',
        'status': 'HalfDay',
      });
    });

    test('getAttendance throws ServerException for a malformed envelope', () {
      when(
        () => api.get<Object>(
          'attendance',
          queryParameters: any(named: 'queryParameters'),
        ),
      ).thenAnswer((_) async => const {'data': 'nope'});

      expect(
        () => source.getAttendance(const AttendanceListQuery()),
        throwsA(isA<ServerException>()),
      );
    });

    test('getAttendanceRecord reads one row', () async {
      when(
        () => api.get<Object>('attendance/a1'),
      ).thenAnswer((_) async => envelope(attendanceJson()));

      final model = await source.getAttendanceRecord('a1');

      expect(model.employeeName, 'Imran Khan');
    });

    test('createAttendance posts the request', () async {
      final body = AttendanceRequestModel.fromEntry(sampleEntry());
      when(
        () => api.post<Object>('attendance', data: any(named: 'data')),
      ).thenAnswer((_) async => envelope(attendanceJson()));

      await source.createAttendance(body);

      verify(
        () => api.post<Object>('attendance', data: body.toJson()),
      ).called(1);
    });

    test('updateAttendance puts the change to the row', () async {
      final body = AttendanceUpdateRequestModel.fromChange(sampleChange());
      when(
        () => api.put<Object>('attendance/a1', data: any(named: 'data')),
      ).thenAnswer((_) async => envelope(attendanceJson()));

      await source.updateAttendance('a1', body);

      verify(
        () => api.put<Object>('attendance/a1', data: body.toJson()),
      ).called(1);
    });

    test('bulkAttendance posts to /attendance/bulk', () async {
      final body = BulkAttendanceRequestModel.fromRequest(
        AttendanceBulkRequest(records: [sampleEntry()]),
      );
      when(
        () => api.post<Object>('attendance/bulk', data: any(named: 'data')),
      ).thenAnswer(
        (_) async => envelope({
          'created': 1,
          'updated': 0,
          'skipped': 0,
          'records': [attendanceJson()],
        }),
      );

      final result = await source.bulkAttendance(body);

      expect(result.created, 1);
    });
  });

  group('AttendanceLookupRemoteDataSourceImpl', () {
    late AttendanceLookupRemoteDataSourceImpl source;

    setUp(() => source = AttendanceLookupRemoteDataSourceImpl(api));

    test(
      'getActiveEmployees asks for active employees, 200 per page',
      () async {
        when(
          () => api.get<Object>(
            'employees',
            queryParameters: any(named: 'queryParameters'),
          ),
        ).thenAnswer(
          (_) async => pagedEnvelope([
            {'id': 'e1', 'fullName': 'Ravi Kumar', 'role': null, 'phone': 'x'},
          ]),
        );

        final employees = await source.getActiveEmployees();

        expect(employees.single.fullName, 'Ravi Kumar');
        expect(capturedQuery('employees'), {
          'page': 1,
          'pageSize': 200,
          'isActive': 'true',
        });
      },
    );

    test('getProjects reads the visible projects', () async {
      when(
        () => api.get<Object>(
          'projects',
          queryParameters: any(named: 'queryParameters'),
        ),
      ).thenAnswer(
        (_) async => pagedEnvelope([
          {
            'id': 'p1',
            'name': 'Greenfield',
            'status': 'Active',
            'clientName': 'Northstar',
          },
        ]),
      );

      final projects = await source.getProjects();

      expect(projects.single.name, 'Greenfield');
    });

    test('getBusinessWeek reads weekStartsOn from /business', () async {
      when(() => api.get<Object>('business')).thenAnswer(
        (_) async => envelope({'name': 'Heaven', 'weekStartsOn': 'Saturday'}),
      );

      final week = await source.getBusinessWeek();

      expect(week.weekStartDay, DateTime.saturday);
    });
  });
}
