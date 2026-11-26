import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_request.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_period.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';
import 'package:heavens_architecture/features/attendance/domain/validation/attendance_validator.dart';

import '../../fixtures/attendance_fixtures.dart';

void main() {
  group('AttendancePeriod', () {
    test('a day covers only that date', () {
      final period = AttendancePeriod.day(DateTime(2026, 10, 29, 18));

      expect(period.from, DateTime.utc(2026, 10, 29));
      expect(period.isSingleDay, isTrue);
    });

    test('a Monday week contains the Thursday', () {
      // 29 Oct 2026 is a Thursday.
      final period = AttendancePeriod.weekContaining(
        DateTime.utc(2026, 10, 29),
        DateTime.monday,
      );

      expect(period.from, DateTime.utc(2026, 10, 26));
      expect(period.to, DateTime.utc(2026, 11));
    });

    test('a Sunday week starts on the Sunday before', () {
      final period = AttendancePeriod.weekContaining(
        DateTime.utc(2026, 10, 29),
        DateTime.sunday,
      );

      expect(period.from, DateTime.utc(2026, 10, 25));
      expect(period.to, DateTime.utc(2026, 10, 31));
    });

    test('the week start day itself opens its own week', () {
      final period = AttendancePeriod.weekContaining(
        DateTime.utc(2026, 10, 26),
        DateTime.monday,
      );

      expect(period.from, DateTime.utc(2026, 10, 26));
    });

    test('an invalid week start is refused', () {
      expect(
        () => AttendancePeriod.weekContaining(DateTime.utc(2026), 0),
        throwsArgumentError,
      );
    });
  });

  // Mirrors AttendanceRequestValidator and BulkAttendanceRequestValidator in
  // ../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Attendance/AttendanceContracts.cs.
  group('AttendanceValidator', () {
    Map<String, List<String>> fields({
      Decimal? hours,
      Decimal? shifts,
      AttendanceStatus status = AttendanceStatus.fullDay,
      String? note,
    }) => AttendanceValidator.validateFields(
      status: status,
      overtimeHours: hours ?? Decimal.zero,
      overtimeShifts: shifts ?? Decimal.zero,
      note: note,
    );

    test('accepts the inclusive limits', () {
      expect(
        fields(hours: Decimal.fromInt(24), shifts: Decimal.fromInt(3)),
        isEmpty,
      );
    });

    test('refuses overtime outside 0 to 24 hours and 0 to 3 shifts', () {
      expect(fields(hours: Decimal.parse('24.5')).keys, ['overtimeHours']);
      expect(fields(hours: Decimal.fromInt(-1)).keys, ['overtimeHours']);
      expect(fields(shifts: Decimal.fromInt(4)).keys, ['overtimeShifts']);
    });

    test('refuses a note over 1000 characters', () {
      expect(fields(note: 'n' * 1001).keys, ['note']);
    });

    test('bulk refuses more than 500 rows', () {
      final errors = AttendanceValidator.validateBulk(
        AttendanceBulkRequest(records: List.filled(501, sampleEntry())),
      );

      expect(errors['records'], ['At most 500 records per bulk request.']);
    });

    test('bulk row errors use the server keys', () {
      final errors = AttendanceValidator.validateBulk(
        AttendanceBulkRequest(
          records: [
            sampleEntry(),
            sampleEntry(overtimeShifts: Decimal.fromInt(5)),
          ],
        ),
      );

      expect(errors.keys, ['records[1].overtimeShifts']);
    });
  });
}
