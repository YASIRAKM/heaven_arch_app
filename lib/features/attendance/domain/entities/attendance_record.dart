import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';

part 'attendance_record.freezed.dart';

/// One employee's attendance on one date (`AttendanceDto`). [units] are the
/// payable units the server derived from the status and business policy.
@freezed
abstract class AttendanceRecord with _$AttendanceRecord {
  const factory AttendanceRecord({
    required String id,
    required String employeeId,
    required String employeeName,
    required DateTime workDate,
    required AttendanceStatus status,
    required Decimal units,
    required Decimal overtimeHours,
    required Decimal overtimeShifts,
    required DateTime createdAtUtc,
    required DateTime updatedAtUtc,
    String? projectId,
    String? projectName,
    String? note,
    String? createdByUserId,
  }) = _AttendanceRecord;
}
