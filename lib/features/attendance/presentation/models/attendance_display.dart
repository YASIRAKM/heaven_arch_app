import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:intl/intl.dart';

/// Display text for attendance values. Formatting lives in presentation.
extension AttendanceStatusDisplay on AttendanceStatus {
  String get label => switch (this) {
    AttendanceStatus.fullDay => 'Full day',
    AttendanceStatus.halfDay => 'Half day',
    AttendanceStatus.absent => 'Absent',
    AttendanceStatus.leave => 'Leave',
    AttendanceStatus.unknown => 'Unknown status',
  };

  /// Short text for a matrix cell; [label] stays the accessible name.
  String get shortLabel => switch (this) {
    AttendanceStatus.fullDay => 'Full',
    AttendanceStatus.halfDay => 'Half',
    AttendanceStatus.absent => 'Absent',
    AttendanceStatus.leave => 'Leave',
    AttendanceStatus.unknown => '?',
  };

  StatusTone get tone => switch (this) {
    AttendanceStatus.fullDay => StatusTone.success,
    AttendanceStatus.halfDay => StatusTone.warning,
    AttendanceStatus.absent => StatusTone.danger,
    AttendanceStatus.leave => StatusTone.info,
    AttendanceStatus.unknown => StatusTone.neutral,
  };
}

extension AttendanceRecordDisplay on AttendanceRecord {
  /// Overtime with its explicit unit (UX 4.4), or a dash when none.
  String get overtimeSummary => overtimeTotals(overtimeHours, overtimeShifts);

  String get allocationLabel => projectName ?? 'Unassigned';

  String get unitsLabel => units.toString();
}

// The shared date helpers have no weekday form yet; kept here until
// `shared/formatting/date_format.dart` gains one.
final _weekday = DateFormat('EEE d', 'en_US');
final _weekdayLong = DateFormat('EEEE d MMM', 'en_US');

/// A matrix column heading (`Thu 29`), from the value's own fields.
String formatMatrixDay(DateTime date) =>
    _weekday.format(DateTime(date.year, date.month, date.day));

/// The spoken form of a matrix day (`Thursday 29 Oct`).
String formatMatrixDayLong(DateTime date) =>
    _weekdayLong.format(DateTime(date.year, date.month, date.day));

/// Overtime totals with explicit units, or a dash when none.
String overtimeTotals(Decimal hours, Decimal shifts) {
  final parts = [
    if (hours > Decimal.zero)
      '$hours ${hours == Decimal.one ? 'hour' : 'hours'}',
    if (shifts > Decimal.zero)
      '$shifts ${shifts == Decimal.one ? 'shift' : 'shifts'}',
  ];
  return parts.isEmpty ? '—' : parts.join(' · ');
}
