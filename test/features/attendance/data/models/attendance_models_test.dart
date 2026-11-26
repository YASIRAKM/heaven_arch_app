import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_project_option_model.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_record_model.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_request_model.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_update_request_model.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_wire.dart';
import 'package:heavens_architecture/features/attendance/data/models/bulk_attendance_request_model.dart';
import 'package:heavens_architecture/features/attendance/data/models/bulk_attendance_result_model.dart';
import 'package:heavens_architecture/features/attendance/data/models/business_week_model.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_request.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_project_option.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';

import '../../fixtures/attendance_fixtures.dart';

void main() {
  group('AttendanceRecordModel', () {
    test('parses the real payload into an entity', () {
      final record = AttendanceRecordModel.fromJson(
        attendanceJson(),
      ).toEntity();

      expect(record.employeeId, attendanceEmployeeId);
      expect(record.employeeName, 'Imran Khan');
      expect(record.workDate, DateTime.utc(2023, 2, 8));
      expect(record.status, AttendanceStatus.halfDay);
      expect(record.units, Decimal.parse('0.5'));
      expect(record.projectName, 'Villa - Whitefield (Postman)');
      expect(record.overtimeShifts, Decimal.zero);
      expect(record.createdAtUtc.isUtc, isTrue);
    });

    test('reads integer numbers and a null project', () {
      final record = AttendanceRecordModel.fromJson(
        attendanceJson(
          status: 'FullDay',
          units: 1,
          projectId: null,
          projectName: null,
          overtimeHours: 2,
        ),
      ).toEntity();

      expect(record.units, Decimal.one);
      expect(record.overtimeHours, Decimal.fromInt(2));
      expect(record.projectId, isNull);
    });

    test('maps an unknown status to unknown instead of failing', () {
      final record = AttendanceRecordModel.fromJson(
        attendanceJson(status: 'Holiday'),
      ).toEntity();

      expect(record.status, AttendanceStatus.unknown);
    });

    test('round-trips through toJson', () {
      final model = AttendanceRecordModel.fromJson(attendanceJson());

      expect(AttendanceRecordModel.fromJson(model.toJson()), model);
    });
  });

  group('requests', () {
    test('AttendanceRequest matches the contract', () {
      final json = AttendanceRequestModel.fromEntry(
        sampleEntry(overtimeHours: Decimal.fromInt(2), note: '  '),
      ).toJson();

      expect(json, {
        'employeeId': 'e1',
        'workDate': '2026-10-29',
        'status': 'FullDay',
        'projectId': 'p1',
        'overtimeHours': 2,
        'overtimeShifts': 0,
        'note': null,
      });
    });

    test('AttendanceUpdateRequest matches the contract', () {
      final json = AttendanceUpdateRequestModel.fromChange(
        sampleChange(overtimeHours: Decimal.parse('1.5')),
      ).toJson();

      expect(json, {
        'status': 'HalfDay',
        'projectId': 'p1',
        'overtimeHours': 1.5,
        'overtimeShifts': 0,
        'note': null,
      });
    });

    test('BulkAttendanceRequest nests each row', () {
      final json = BulkAttendanceRequestModel.fromRequest(
        AttendanceBulkRequest(records: [sampleEntry()]),
      ).toJson();

      expect(json['overwriteExisting'], isFalse);
      expect((json['records'] as List).single, {
        'employeeId': 'e1',
        'workDate': '2026-10-29',
        'status': 'FullDay',
        'projectId': 'p1',
        'overtimeHours': 0,
        'overtimeShifts': 0,
        'note': null,
      });
    });
  });

  test('BulkAttendanceResult parses the counts and rows', () {
    final result = BulkAttendanceResultModel.fromJson({
      'created': 3,
      'updated': 0,
      'skipped': 1,
      'records': [attendanceJson()],
    }).toEntity();

    expect(result.created, 3);
    expect(result.skipped, 1);
    expect(result.records.single.status, AttendanceStatus.halfDay);
  });

  test('project options keep status, so closed projects can be left out', () {
    final project = AttendanceProjectOptionModel.fromJson({
      'id': attendanceProjectId,
      'name': 'Villa',
      'status': 'Closed',
      'clientName': 'Mr. Rahul Sharma',
      'category': 'NewBuilding',
    }).toEntity();

    expect(project.status, ProjectOptionStatus.closed);
    expect(project.acceptsAttendance, isFalse);
  });

  test('business week reads the .NET day name', () {
    expect(
      const BusinessWeekModel(weekStartsOn: 'Sunday').weekStartDay,
      DateTime.sunday,
    );
    expect(
      BusinessWeekModel.fromJson(const {'weekStartsOn': null}).weekStartDay,
      DateTime.monday,
    );
  });

  test('status wire values are PascalCase and unknown is never sent', () {
    expect(AttendanceWire.statusToWire(AttendanceStatus.leave), 'Leave');
    expect(
      () => AttendanceWire.statusToWire(AttendanceStatus.unknown),
      throwsArgumentError,
    );
  });
}
