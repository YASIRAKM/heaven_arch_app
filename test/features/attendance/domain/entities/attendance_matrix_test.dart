import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_matrix.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_period.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record_set.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';

import '../../fixtures/attendance_fixtures.dart';

void main() {
  // Monday 26 Oct to Sunday 1 Nov 2026.
  final week = AttendancePeriod.weekContaining(
    DateTime.utc(2026, 10, 29),
    DateTime.monday,
  );

  AttendanceRecord row(
    String id,
    String employeeId,
    String name,
    DateTime day, {
    AttendanceStatus status = AttendanceStatus.fullDay,
    String units = '1',
    String hours = '0',
    String shifts = '0',
  }) =>
      sampleRecord(
        id: id,
        employeeId: employeeId,
        employeeName: name,
        status: status,
      ).copyWith(
        workDate: day,
        units: Decimal.parse(units),
        overtimeHours: Decimal.parse(hours),
        overtimeShifts: Decimal.parse(shifts),
      );

  group('AttendanceMatrix.build', () {
    test('has one column per day of the week, in order', () {
      final matrix = AttendanceMatrix.build(
        period: week,
        set: const AttendanceRecordSet(records: [], totalCount: 0),
      );

      expect(matrix.days.length, 7);
      expect(matrix.days.first, DateTime.utc(2026, 10, 26));
      expect(matrix.days.last, DateTime.utc(2026, 11));
      expect(matrix.isEmpty, isTrue);
      expect(matrix.totalUnits, Decimal.zero);
    });

    test('places each row under its employee and day', () {
      final monday = row('a1', 'e1', 'Ravi Kumar', DateTime.utc(2026, 10, 26));
      final thursday = row(
        'a2',
        'e1',
        'Ravi Kumar',
        DateTime.utc(2026, 10, 29),
        status: AttendanceStatus.halfDay,
        units: '0.5',
      );

      final matrix = AttendanceMatrix.build(
        period: week,
        set: AttendanceRecordSet(records: [thursday, monday], totalCount: 2),
      );

      final cells = matrix.rows.single.cells;
      expect(cells[0], monday);
      expect(cells[3], thursday);
      expect(matrix.rows.single.recordedDays, 2);
    });

    test('sums the server units and overtime per employee and per day', () {
      final matrix = AttendanceMatrix.build(
        period: week,
        set: AttendanceRecordSet(
          records: [
            row('a1', 'e1', 'Ravi', DateTime.utc(2026, 10, 26), hours: '1.5'),
            row(
              'a2',
              'e1',
              'Ravi',
              DateTime.utc(2026, 10, 27),
              units: '0.5',
              shifts: '1',
            ),
            row('a3', 'e2', 'Imran', DateTime.utc(2026, 10, 26)),
          ],
          totalCount: 3,
        ),
      );

      final ravi = matrix.rows.firstWhere((r) => r.employeeId == 'e1');
      expect(ravi.units, Decimal.parse('1.5'));
      expect(ravi.overtimeHours, Decimal.parse('1.5'));
      expect(ravi.overtimeShifts, Decimal.one);
      expect(matrix.dayUnits[0], Decimal.fromInt(2));
      expect(matrix.dayUnits[1], Decimal.parse('0.5'));
      expect(matrix.totalUnits, Decimal.parse('2.5'));
    });

    test('sorts employees by name, ignoring case', () {
      final matrix = AttendanceMatrix.build(
        period: week,
        set: AttendanceRecordSet(
          records: [
            row('a1', 'e1', 'ravi', DateTime.utc(2026, 10, 26)),
            row('a2', 'e2', 'Imran', DateTime.utc(2026, 10, 26)),
          ],
          totalCount: 2,
        ),
      );

      expect(matrix.rows.map((r) => r.employeeName), ['Imran', 'ravi']);
    });

    test('ignores rows outside the period', () {
      final matrix = AttendanceMatrix.build(
        period: week,
        set: AttendanceRecordSet(
          records: [row('a1', 'e1', 'Ravi', DateTime.utc(2026, 11, 2))],
          totalCount: 1,
        ),
      );

      expect(matrix.isEmpty, isTrue);
    });

    test('says when the server had more rows than were read', () {
      final matrix = AttendanceMatrix.build(
        period: week,
        set: AttendanceRecordSet(
          records: [row('a1', 'e1', 'Ravi', DateTime.utc(2026, 10, 26))],
          totalCount: 2500,
        ),
      );

      expect(matrix.isComplete, isFalse);
      expect(matrix.totalCount, 2500);
    });
  });

  group('AttendanceRecordSet', () {
    test('is complete only when every counted row was read', () {
      final one = [sampleRecord()];

      expect(AttendanceRecordSet(records: one, totalCount: 1).isComplete, true);
      expect(
        AttendanceRecordSet(records: one, totalCount: 2).isComplete,
        false,
      );
    });

    test('finds the row of one employee', () {
      final set = AttendanceRecordSet(
        records: [
          sampleRecord(),
          sampleRecord(id: 'a2', employeeId: 'e2'),
        ],
        totalCount: 2,
      );

      expect(set.forEmployee('e2')?.id, 'a2');
      expect(set.forEmployee('e9'), isNull);
    });
  });
}
