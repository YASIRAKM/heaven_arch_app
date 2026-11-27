import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_matrix.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_display.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

/// Lays an [AttendanceMatrix] out for the screen: a labelled table that
/// scrolls sideways on expanded screens, and one card per employee with
/// seven day chips on compact and medium (UX 4.4 "tablet intentional
/// labeled scroll or row cards; mobile employee-day cards").
///
/// Both use the primary scroll controller, so they scroll with the page
/// header of a `ModulePageFrame`.
class AttendanceMatrixGrid extends StatelessWidget {
  const AttendanceMatrixGrid({
    required this.matrix,
    required this.onOpen,
    super.key,
  });

  final AttendanceMatrix matrix;
  final ValueChanged<AttendanceRecord> onOpen;

  @override
  Widget build(BuildContext context) =>
      context.screenSizeClass == ScreenSize.expanded
      ? _MatrixTable(matrix: matrix, onOpen: onOpen)
      : _MatrixCards(matrix: matrix, onOpen: onOpen);
}

abstract final class _Widths {
  static const double employee = 200;
  static const double day = 84;
  static const double units = 84;
  static const double overtime = 150;
  static const double padding = 12;

  static double table(int days) =>
      employee + day * days + units + overtime + padding * 2;
}

class _MatrixTable extends StatelessWidget {
  const _MatrixTable({required this.matrix, required this.onOpen});

  final AttendanceMatrix matrix;
  final ValueChanged<AttendanceRecord> onOpen;

  @override
  Widget build(BuildContext context) {
    final rows = matrix.rows;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = math.max(
          _Widths.table(matrix.days.length),
          constraints.maxWidth,
        );
        // The rows stay lazy; only the sideways scroll wraps the list, so
        // the header, rows and totals scroll sideways together.
        return Scrollbar(
          notificationPredicate: (n) => n.metrics.axis == Axis.horizontal,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: width,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: _Widths.padding,
                  vertical: 8,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _HeaderRow(days: matrix.days),
                    Expanded(
                      child: ListView.builder(
                        primary: true,
                        itemCount: rows.length + 1,
                        itemBuilder: (context, index) {
                          if (index == rows.length) {
                            return _TotalsRow(matrix: matrix);
                          }
                          final row = rows[index];
                          return _TableRow(
                            key: ValueKey(row.employeeId),
                            row: row,
                            days: matrix.days,
                            onOpen: onOpen,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _HeaderRow extends StatelessWidget {
  const _HeaderRow({required this.days});

  final List<DateTime> days;

  @override
  Widget build(BuildContext context) {
    final style = context.textTheme.labelSmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
      fontWeight: FontWeight.w600,
    );
    return _RowFrame(
      child: Row(
        children: [
          SizedBox(
            width: _Widths.employee,
            child: Text('Employee', style: style),
          ),
          for (final day in days)
            SizedBox(
              width: _Widths.day,
              child: Semantics(
                label: formatMatrixDayLong(day),
                excludeSemantics: true,
                child: Text(
                  formatMatrixDay(day),
                  style: style,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          SizedBox(
            width: _Widths.units,
            child: Text('Units', style: style, textAlign: TextAlign.end),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text('Overtime', style: style)),
        ],
      ),
    );
  }
}

class _TableRow extends StatelessWidget {
  const _TableRow({
    required this.row,
    required this.days,
    required this.onOpen,
    super.key,
  });

  final AttendanceMatrixRow row;
  final List<DateTime> days;
  final ValueChanged<AttendanceRecord> onOpen;

  @override
  Widget build(BuildContext context) {
    return _RowFrame(
      child: Row(
        children: [
          SizedBox(
            width: _Widths.employee,
            child: Text(
              row.employeeName,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          for (final (index, day) in days.indexed)
            SizedBox(
              width: _Widths.day,
              child: Center(
                child: _MatrixCell(
                  record: row.cells[index],
                  employeeName: row.employeeName,
                  day: day,
                  onOpen: onOpen,
                ),
              ),
            ),
          SizedBox(
            width: _Widths.units,
            child: Text('${row.units}', textAlign: TextAlign.end),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              overtimeTotals(row.overtimeHours, row.overtimeShifts),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _TotalsRow extends StatelessWidget {
  const _TotalsRow({required this.matrix});

  final AttendanceMatrix matrix;

  @override
  Widget build(BuildContext context) {
    final style = context.textTheme.bodyMedium?.copyWith(
      fontWeight: FontWeight.w700,
    );
    return _RowFrame(
      last: true,
      child: Row(
        children: [
          SizedBox(
            width: _Widths.employee,
            child: Text('Payable units per day', style: style),
          ),
          for (final (index, day) in matrix.days.indexed)
            SizedBox(
              width: _Widths.day,
              child: Semantics(
                label:
                    '${formatMatrixDayLong(day)}: '
                    '${matrix.dayUnits[index]} payable units',
                excludeSemantics: true,
                child: Text(
                  '${matrix.dayUnits[index]}',
                  style: style,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          SizedBox(
            width: _Widths.units,
            child: Semantics(
              label: 'Week total: ${matrix.totalUnits} payable units',
              excludeSemantics: true,
              child: Text(
                '${matrix.totalUnits}',
                style: style,
                textAlign: TextAlign.end,
              ),
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}

class _RowFrame extends StatelessWidget {
  const _RowFrame({required this.child, this.last = false});

  final Widget child;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final border = BorderSide(color: context.colorScheme.outlineVariant);
    return Container(
      constraints: const BoxConstraints(minHeight: 52),
      padding: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        border: last ? Border(top: border) : Border(bottom: border),
      ),
      alignment: Alignment.centerLeft,
      child: child,
    );
  }
}

class _MatrixCards extends StatelessWidget {
  const _MatrixCards({required this.matrix, required this.onOpen});

  final AttendanceMatrix matrix;
  final ValueChanged<AttendanceRecord> onOpen;

  @override
  Widget build(BuildContext context) {
    final rows = matrix.rows;
    return ListView.separated(
      primary: true,
      padding: const EdgeInsets.all(12),
      itemCount: rows.length + 1,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        if (index == rows.length) {
          return _WeekTotalCard(matrix: matrix);
        }
        final row = rows[index];
        return _EmployeeWeekCard(
          key: ValueKey(row.employeeId),
          row: row,
          days: matrix.days,
          onOpen: onOpen,
        );
      },
    );
  }
}

class _EmployeeWeekCard extends StatelessWidget {
  const _EmployeeWeekCard({
    required this.row,
    required this.days,
    required this.onOpen,
    super.key,
  });

  final AttendanceMatrixRow row;
  final List<DateTime> days;
  final ValueChanged<AttendanceRecord> onOpen;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final overtime = overtimeTotals(row.overtimeHours, row.overtimeShifts);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: scheme.outlineVariant),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Text(
            row.employeeName,
            style: context.textTheme.titleSmall,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            '${row.units} payable units · ${row.recordedDays} of '
            '${days.length} days recorded'
            '${overtime == '—' ? '' : ' · Overtime $overtime'}',
            style: context.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final (index, day) in days.indexed)
                SizedBox(
                  width: 76,
                  child: Column(
                    spacing: 2,
                    children: [
                      ExcludeSemantics(
                        child: Text(
                          formatMatrixDay(day),
                          style: context.textTheme.labelSmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      _MatrixCell(
                        record: row.cells[index],
                        employeeName: row.employeeName,
                        day: day,
                        onOpen: onOpen,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WeekTotalCard extends StatelessWidget {
  const _WeekTotalCard({required this.matrix});

  final AttendanceMatrix matrix;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(
        'Week total: ${matrix.totalUnits} payable units',
        style: context.textTheme.titleSmall,
      ),
    );
  }
}

/// One employee-day: the status as text and tone, opening the record; a
/// dash when nothing was recorded. The full sentence is the accessible name
/// and the tooltip.
class _MatrixCell extends StatelessWidget {
  const _MatrixCell({
    required this.record,
    required this.employeeName,
    required this.day,
    required this.onOpen,
  });

  final AttendanceRecord? record;
  final String employeeName;
  final DateTime day;
  final ValueChanged<AttendanceRecord> onOpen;

  @override
  Widget build(BuildContext context) {
    final record = this.record;
    final when = '$employeeName, ${formatMatrixDayLong(day)}';
    if (record == null) {
      // container: each employee-day is its own node; otherwise the row's
      // semantics merge every cell into one long label.
      return Semantics(
        container: true,
        label: '$when: not recorded',
        excludeSemantics: true,
        child: const SizedBox(
          height: 48,
          child: Center(child: Text('—')),
        ),
      );
    }
    final label =
        '$when: ${record.status.label}, ${record.unitsLabel} units'
        '${record.projectName == null ? '' : ', ${record.projectName}'}';
    return Tooltip(
      message: label,
      child: Semantics(
        container: true,
        button: true,
        label: '$label. Open record',
        excludeSemantics: true,
        child: InkWell(
          onTap: () => onOpen(record),
          borderRadius: BorderRadius.circular(8),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
            child: Center(
              child: StatusBadge(
                label: record.status.shortLabel,
                tone: record.status.tone,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
