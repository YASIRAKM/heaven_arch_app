import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_quick_entry_draft.dart';

/// The errors shown on one quick-entry row, by field.
@immutable
final class QuickEntryRowErrors {
  const QuickEntryRowErrors({this.status, this.hours, this.shifts, this.other});

  /// Picks [employeeId]'s errors out of the screen's error map.
  factory QuickEntryRowErrors.of(
    Map<String, String> errors,
    String employeeId,
  ) {
    String? field(String name) =>
        errors[AttendanceQuickEntryDraft.errorKey(employeeId, name)];
    final prefix = '$employeeId.';
    const shown = {'status', 'overtimeHours', 'overtimeShifts'};
    final rest = [
      for (final MapEntry(:key, :value) in errors.entries)
        if (key.startsWith(prefix) &&
            !shown.contains(key.substring(prefix.length)))
          value,
    ];
    return QuickEntryRowErrors(
      status: field('status'),
      hours: field('overtimeHours'),
      shifts: field('overtimeShifts'),
      other: rest.isEmpty ? null : rest.join(' '),
    );
  }

  final String? status;
  final String? hours;
  final String? shifts;

  /// Any other server message for the row (employee, note).
  final String? other;
}
