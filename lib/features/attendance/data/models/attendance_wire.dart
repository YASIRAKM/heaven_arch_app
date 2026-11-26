import 'package:heavens_architecture/features/attendance/domain/entities/attendance_project_option.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';

/// Wire values of the enums attendance uses. Enums travel as PascalCase
/// strings; unknown values map to a safe `unknown` instead of failing.
abstract final class AttendanceWire {
  static AttendanceStatus statusFromWire(String? value) => switch (value) {
    'FullDay' => AttendanceStatus.fullDay,
    'HalfDay' => AttendanceStatus.halfDay,
    'Absent' => AttendanceStatus.absent,
    'Leave' => AttendanceStatus.leave,
    _ => AttendanceStatus.unknown,
  };

  /// Throws [ArgumentError] for [AttendanceStatus.unknown], which validation
  /// blocks before any request is built.
  static String statusToWire(AttendanceStatus value) => switch (value) {
    AttendanceStatus.fullDay => 'FullDay',
    AttendanceStatus.halfDay => 'HalfDay',
    AttendanceStatus.absent => 'Absent',
    AttendanceStatus.leave => 'Leave',
    AttendanceStatus.unknown => throw ArgumentError.value(
      value,
      'value',
      'An unknown status cannot be sent',
    ),
  };

  static ProjectOptionStatus projectStatusFromWire(String? value) =>
      switch (value) {
        'Planned' => ProjectOptionStatus.planned,
        'Active' => ProjectOptionStatus.active,
        'OnHold' => ProjectOptionStatus.onHold,
        'Closed' => ProjectOptionStatus.closed,
        _ => ProjectOptionStatus.unknown,
      };

  /// .NET `DayOfWeek` names to `DateTime.monday`..`DateTime.sunday`. An
  /// unknown value falls back to Monday, the API's default.
  static int weekdayFromWire(String? value) => switch (value) {
    'Monday' => DateTime.monday,
    'Tuesday' => DateTime.tuesday,
    'Wednesday' => DateTime.wednesday,
    'Thursday' => DateTime.thursday,
    'Friday' => DateTime.friday,
    'Saturday' => DateTime.saturday,
    'Sunday' => DateTime.sunday,
    _ => DateTime.monday,
  };
}
