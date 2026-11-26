import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_request.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_entry.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';

/// One employee's input on the quick-entry screen. Overtime is kept as typed
/// so a half-typed value survives a rebuild.
@immutable
final class QuickEntryRowDraft {
  const QuickEntryRowDraft({
    this.status,
    this.overtimeHours = '',
    this.overtimeShifts = '',
  });

  /// Null leaves the employee out of the request.
  final AttendanceStatus? status;
  final String overtimeHours;
  final String overtimeShifts;

  QuickEntryRowDraft withStatus(AttendanceStatus? value) => QuickEntryRowDraft(
    status: value,
    overtimeHours: overtimeHours,
    overtimeShifts: overtimeShifts,
  );

  QuickEntryRowDraft withOvertimeHours(String value) => QuickEntryRowDraft(
    status: status,
    overtimeHours: value,
    overtimeShifts: overtimeShifts,
  );

  QuickEntryRowDraft withOvertimeShifts(String value) => QuickEntryRowDraft(
    status: status,
    overtimeHours: overtimeHours,
    overtimeShifts: value,
  );

  @override
  bool operator ==(Object other) =>
      other is QuickEntryRowDraft &&
      other.status == status &&
      other.overtimeHours == overtimeHours &&
      other.overtimeShifts == overtimeShifts;

  @override
  int get hashCode => Object.hash(status, overtimeHours, overtimeShifts);
}

/// What a submit attempt produced: either a request ready for
/// `POST /attendance/bulk` with the employee behind each row index, or
/// local errors keyed like [AttendanceQuickEntryDraft.errorKey].
@immutable
final class QuickEntrySubmission {
  const QuickEntrySubmission._({
    required this.request,
    required this.employeeIds,
    required this.errors,
  });

  final AttendanceBulkRequest? request;

  /// `records[i]` of [request] is for `employeeIds[i]`.
  final List<String> employeeIds;
  final Map<String, String> errors;
}

/// The quick-entry form (UX 4.4 "daily register/quick entry"): one date,
/// one optional project allocation for every row, the API's
/// `overwriteExisting` switch, and a status plus overtime per employee.
@immutable
final class AttendanceQuickEntryDraft {
  const AttendanceQuickEntryDraft({
    this.rows = const {},
    this.projectId,
    this.overwriteExisting = false,
  });

  /// Error key for the project field.
  static const projectKey = 'projectId';

  /// Error key for the request as a whole (no rows chosen).
  static const recordsKey = 'records';

  /// Error key for one employee's field (`overtimeHours`, `status`, ...).
  static String errorKey(String employeeId, String field) =>
      '$employeeId.$field';

  final Map<String, QuickEntryRowDraft> rows;
  final String? projectId;

  /// API default false: rows already recorded for the date are skipped.
  final bool overwriteExisting;

  QuickEntryRowDraft row(String employeeId) =>
      rows[employeeId] ?? const QuickEntryRowDraft();

  /// Employees with a status chosen.
  int get chosenCount => rows.values.where((r) => r.status != null).length;

  AttendanceQuickEntryDraft withRow(
    String employeeId,
    QuickEntryRowDraft row,
  ) => AttendanceQuickEntryDraft(
    rows: {...rows, employeeId: row},
    projectId: projectId,
    overwriteExisting: overwriteExisting,
  );

  AttendanceQuickEntryDraft withProject(String? value) =>
      AttendanceQuickEntryDraft(
        rows: rows,
        projectId: value,
        overwriteExisting: overwriteExisting,
      );

  AttendanceQuickEntryDraft withOverwrite({required bool value}) =>
      AttendanceQuickEntryDraft(
        rows: rows,
        projectId: projectId,
        overwriteExisting: value,
      );

  /// Gives every employee in [employeeIds] [status], keeping overtime.
  AttendanceQuickEntryDraft markAll(
    Iterable<String> employeeIds,
    AttendanceStatus status,
  ) => AttendanceQuickEntryDraft(
    rows: {
      ...rows,
      for (final id in employeeIds) id: row(id).withStatus(status),
    },
    projectId: projectId,
    overwriteExisting: overwriteExisting,
  );

  /// Empties every row, keeping the project and the overwrite choice.
  AttendanceQuickEntryDraft cleared() => AttendanceQuickEntryDraft(
    projectId: projectId,
    overwriteExisting: overwriteExisting,
  );

  /// Builds the request for [date] from the rows with a status, in
  /// [employeeOrder]. Only checks what the request cannot be built without
  /// (a number, a project for a Site Supervisor, at least one row); the
  /// API's ranges are checked by the use case and the server.
  QuickEntrySubmission submit({
    required DateTime date,
    required List<String> employeeOrder,
    required bool projectRequired,
  }) {
    final errors = <String, String>{};
    final entries = <AttendanceEntry>[];
    final ids = <String>[];
    if (projectRequired && projectId == null) {
      errors[projectKey] = 'Choose a project for these rows.';
    }
    for (final id in employeeOrder) {
      final draft = row(id);
      final status = draft.status;
      if (status == null) continue;
      final hours = _parse(draft.overtimeHours);
      final shifts = _parse(draft.overtimeShifts);
      if (hours == null) {
        errors[errorKey(id, 'overtimeHours')] = 'Enter a number of hours.';
      }
      if (shifts == null) {
        errors[errorKey(id, 'overtimeShifts')] = 'Enter a number of shifts.';
      }
      if (hours == null || shifts == null) continue;
      ids.add(id);
      entries.add(
        AttendanceEntry(
          employeeId: id,
          workDate: date,
          status: status,
          overtimeHours: hours,
          overtimeShifts: shifts,
          projectId: projectId,
        ),
      );
    }
    if (entries.isEmpty && errors.isEmpty) {
      errors[recordsKey] = 'Choose a status for at least one employee.';
    }
    return QuickEntrySubmission._(
      request: errors.isEmpty
          ? AttendanceBulkRequest(
              records: entries,
              overwriteExisting: overwriteExisting,
            )
          : null,
      employeeIds: ids,
      errors: errors,
    );
  }

  /// Moves the API's `records[i].field` errors onto the employee sent at
  /// index i. Other keys (`records`, `projectId`) pass through.
  static Map<String, String> rowErrorsFromServer(
    Map<String, String> fields,
    List<String> employeeIds,
  ) {
    final result = <String, String>{};
    for (final MapEntry(:key, :value) in fields.entries) {
      final match = _rowField.firstMatch(key);
      final index = match == null ? null : int.parse(match.group(1)!);
      if (match != null && index! < employeeIds.length) {
        final field = match.group(2)!;
        // Every row shares the one project field.
        if (field == projectKey) {
          result[projectKey] = value;
        } else {
          result[errorKey(employeeIds[index], field)] = value;
        }
      } else {
        result[key] = value;
      }
    }
    return result;
  }

  static final _rowField = RegExp(r'^records\[(\d+)\]\.(\w+)$');

  static Decimal? _parse(String text) {
    final trimmed = text.trim();
    return trimmed.isEmpty ? Decimal.zero : Decimal.tryParse(trimmed);
  }

  @override
  bool operator ==(Object other) =>
      other is AttendanceQuickEntryDraft &&
      mapEquals(other.rows, rows) &&
      other.projectId == projectId &&
      other.overwriteExisting == overwriteExisting;

  @override
  int get hashCode => Object.hash(
    Object.hashAllUnordered(
      rows.entries.map((e) => Object.hash(e.key, e.value)),
    ),
    projectId,
    overwriteExisting,
  );
}
