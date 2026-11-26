import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';

part 'attendance_entry.freezed.dart';

/// A new attendance row (`AttendanceRequest`). One per employee per date;
/// the server answers `DUPLICATE_RECORD` for a second one.
@freezed
abstract class AttendanceEntry with _$AttendanceEntry {
  const factory AttendanceEntry({
    required String employeeId,
    required DateTime workDate,
    required AttendanceStatus status,
    required Decimal overtimeHours,
    required Decimal overtimeShifts,
    String? projectId,
    String? note,
  }) = _AttendanceEntry;
}
