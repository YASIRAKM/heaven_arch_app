import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';

/// What a save produced, once the server answered.
@immutable
sealed class AttendanceSaveOutcome {
  const AttendanceSaveOutcome();
}

/// The server saved [record].
final class AttendanceSaved extends AttendanceSaveOutcome {
  const AttendanceSaved(this.record);

  final AttendanceRecord record;
}

/// The server refused a second row for the same employee and date
/// (`DUPLICATE_RECORD`); [existingId] is the row already recorded, which
/// the page opens instead (UX 4.4).
final class AttendanceAlreadyRecorded extends AttendanceSaveOutcome {
  const AttendanceAlreadyRecorded({
    required this.existingId,
    required this.message,
  });

  final String existingId;

  /// The server's explanation.
  final String message;
}
