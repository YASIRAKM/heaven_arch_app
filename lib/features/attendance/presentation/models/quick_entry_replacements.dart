import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record_set.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_quick_entry_draft.dart';

/// The rows a quick-entry save would replace. `POST /attendance/bulk` with
/// `overwriteExisting` sets status, overtime, project allocation and note on
/// every matched row (`AttendanceService.BulkAsync`), and quick entry sends
/// no note, so each replaced row also loses its note.
@immutable
final class QuickEntryReplacements {
  const QuickEntryReplacements._({
    required this.records,
    required this.checkedAll,
  });

  /// What saving [draft] would replace, in [employeeOrder]. [dayRecords] is
  /// what the user can read for the day; [seesEveryRow] is false for a role
  /// the API shows only some rows (a Site Supervisor sees rows on their own
  /// projects), whose replace may still reach rows it cannot list.
  factory QuickEntryReplacements.of({
    required AttendanceQuickEntryDraft draft,
    required List<String> employeeOrder,
    required AttendanceRecordSet? dayRecords,
    required bool seesEveryRow,
  }) {
    if (!draft.overwriteExisting) return none;
    final records = <AttendanceRecord>[
      for (final id in employeeOrder)
        if (draft.row(id).status != null) ?dayRecords?.forEmployee(id),
    ];
    return QuickEntryReplacements._(
      records: records,
      checkedAll: dayRecords != null && dayRecords.isComplete && seesEveryRow,
    );
  }

  /// Nothing will be replaced (the switch is off).
  static const none = QuickEntryReplacements._(records: [], checkedAll: true);

  /// The employees in [employeeOrder] with no row read for the day, for
  /// "Mark everyone": a recorded row is only replaced when the user picks
  /// that employee one by one. Everyone when the day's rows are unknown.
  static List<String> notYetRecorded(
    List<String> employeeOrder,
    AttendanceRecordSet? dayRecords,
  ) => [
    for (final id in employeeOrder)
      if (dayRecords?.forEmployee(id) == null) id,
  ];

  /// Recorded rows of chosen employees that saving will replace.
  final List<AttendanceRecord> records;

  /// False when some rows of the day could not be read, so other chosen
  /// employees may be replaced too.
  final bool checkedAll;

  /// Saving must be confirmed first.
  bool get needsConfirmation => records.isNotEmpty || !checkedAll;
}
