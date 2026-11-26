import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_period.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record_set.dart';

part 'attendance_matrix.freezed.dart';

/// One employee's row of the weekly matrix: a cell per day of the period
/// (null when no row was recorded that day) and the sums of the server's
/// values. Units are the payable units the server derived; nothing here is
/// recalculated.
@freezed
abstract class AttendanceMatrixRow with _$AttendanceMatrixRow {
  const factory AttendanceMatrixRow({
    required String employeeId,
    required String employeeName,
    required List<AttendanceRecord?> cells,
    required Decimal units,
    required Decimal overtimeHours,
    required Decimal overtimeShifts,
  }) = _AttendanceMatrixRow;

  const AttendanceMatrixRow._();

  /// Days of the period with a recorded row.
  int get recordedDays => cells.whereType<AttendanceRecord>().length;
}

/// The weekly matrix (UX 4.4 "weekly matrix/totals"): employees × days of
/// [days], built from the rows `GET /attendance` returned for the period.
/// Only employees with at least one row in the period appear.
@freezed
abstract class AttendanceMatrix with _$AttendanceMatrix {
  const factory AttendanceMatrix({
    required List<DateTime> days,
    required List<AttendanceMatrixRow> rows,

    /// Sum of payable units per day, in the order of [days].
    required List<Decimal> dayUnits,
    required Decimal totalUnits,

    /// False when the period had more rows than were read.
    required bool isComplete,
    required int totalCount,
  }) = _AttendanceMatrix;

  const AttendanceMatrix._();

  /// Lays [set] out by employee and day. Rows outside [period] are ignored.
  factory AttendanceMatrix.build({
    required AttendancePeriod period,
    required AttendanceRecordSet set,
  }) {
    final days = <DateTime>[
      for (
        var day = period.from;
        !day.isAfter(period.to);
        day = day.add(const Duration(days: 1))
      )
        day,
    ];
    final dayIndex = {for (final (i, day) in days.indexed) day: i};
    final byEmployee = <String, List<AttendanceRecord?>>{};
    final names = <String, String>{};
    for (final record in set.records) {
      final index = dayIndex[_dateOnly(record.workDate)];
      if (index == null) continue;
      final cells = byEmployee.putIfAbsent(
        record.employeeId,
        () => List<AttendanceRecord?>.filled(days.length, null),
      );
      // One row per employee per date on the server; keep the first.
      cells[index] ??= record;
      names[record.employeeId] = record.employeeName;
    }

    final rows = [
      for (final MapEntry(key: id, value: cells) in byEmployee.entries)
        _row(id, names[id]!, cells),
    ]..sort(_byName);

    final dayUnits = [
      for (var i = 0; i < days.length; i++)
        rows.fold(
          Decimal.zero,
          (sum, row) => sum + (row.cells[i]?.units ?? Decimal.zero),
        ),
    ];
    return AttendanceMatrix(
      days: days,
      rows: rows,
      dayUnits: dayUnits,
      totalUnits: dayUnits.fold(Decimal.zero, (sum, units) => sum + units),
      isComplete: set.isComplete,
      totalCount: set.totalCount,
    );
  }

  bool get isEmpty => rows.isEmpty;
}

AttendanceMatrixRow _row(
  String employeeId,
  String employeeName,
  List<AttendanceRecord?> cells,
) {
  final recorded = cells.whereType<AttendanceRecord>();
  return AttendanceMatrixRow(
    employeeId: employeeId,
    employeeName: employeeName,
    cells: List.unmodifiable(cells),
    units: recorded.fold(Decimal.zero, (sum, r) => sum + r.units),
    overtimeHours: recorded.fold(
      Decimal.zero,
      (sum, r) => sum + r.overtimeHours,
    ),
    overtimeShifts: recorded.fold(
      Decimal.zero,
      (sum, r) => sum + r.overtimeShifts,
    ),
  );
}

int _byName(AttendanceMatrixRow a, AttendanceMatrixRow b) {
  final byName = a.employeeName.toLowerCase().compareTo(
    b.employeeName.toLowerCase(),
  );
  return byName != 0 ? byName : a.employeeId.compareTo(b.employeeId);
}

DateTime _dateOnly(DateTime value) =>
    DateTime.utc(value.year, value.month, value.day);
