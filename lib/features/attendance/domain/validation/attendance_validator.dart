import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_request.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';

/// Mirrors `AttendanceRequestValidator`, `AttendanceUpdateRequestValidator`
/// and `BulkAttendanceRequestValidator` (`AttendanceContracts.cs`) for fast
/// feedback. The server decides; its `fields` use the same keys.
abstract final class AttendanceValidator {
  static final maxOvertimeHours = Decimal.fromInt(24);
  static final maxOvertimeShifts = Decimal.fromInt(3);
  static const maxNote = 1000;
  static const maxBulkRecords = 500;

  static const message = 'One or more fields are invalid.';

  /// Checks shared by create and edit. Keys are API field names.
  static Map<String, List<String>> validateFields({
    required AttendanceStatus status,
    required Decimal overtimeHours,
    required Decimal overtimeShifts,
    String? employeeId,
    bool checkEmployee = false,
    String? note,
  }) {
    final errors = <String, List<String>>{};
    void add(String field, String text) =>
        (errors[field] ??= <String>[]).add(text);

    if (checkEmployee && (employeeId == null || employeeId.trim().isEmpty)) {
      add('employeeId', 'Choose an employee.');
    }
    if (status == AttendanceStatus.unknown) {
      add('status', 'Choose an attendance status.');
    }
    if (overtimeHours < Decimal.zero || overtimeHours > maxOvertimeHours) {
      add('overtimeHours', 'Enter 0 to 24 overtime hours.');
    }
    if (overtimeShifts < Decimal.zero || overtimeShifts > maxOvertimeShifts) {
      add('overtimeShifts', 'Enter 0 to 3 overtime shifts.');
    }
    if ((note?.length ?? 0) > maxNote) {
      add('note', 'Use $maxNote characters or fewer.');
    }
    return errors;
  }

  /// Bulk rules: 1 to 500 rows, each row valid. Row errors use the server's
  /// `records[i].field` keys.
  static Map<String, List<String>> validateBulk(AttendanceBulkRequest request) {
    final errors = <String, List<String>>{};
    if (request.records.isEmpty) {
      errors['records'] = ['Add at least one attendance row.'];
    } else if (request.records.length > maxBulkRecords) {
      errors['records'] = ['At most 500 records per bulk request.'];
    }
    for (final (index, entry) in request.records.indexed) {
      final rowErrors = validateFields(
        status: entry.status,
        overtimeHours: entry.overtimeHours,
        overtimeShifts: entry.overtimeShifts,
        employeeId: entry.employeeId,
        checkEmployee: true,
        note: entry.note,
      );
      for (final MapEntry(:key, :value) in rowErrors.entries) {
        errors['records[$index].$key'] = value;
      }
    }
    return errors;
  }
}
