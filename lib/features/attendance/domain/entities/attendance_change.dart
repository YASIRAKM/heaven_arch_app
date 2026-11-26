import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';

part 'attendance_change.freezed.dart';

/// An edit to an existing row (`AttendanceUpdateRequest`). Employee and date
/// cannot change. The server audits every edit and refuses rows covered by
/// an approved or paid payroll run (`INVALID_STATE`).
@freezed
abstract class AttendanceChange with _$AttendanceChange {
  const factory AttendanceChange({
    required String attendanceId,
    required AttendanceStatus status,
    required Decimal overtimeHours,
    required Decimal overtimeShifts,
    String? projectId,
    String? note,
  }) = _AttendanceChange;
}
