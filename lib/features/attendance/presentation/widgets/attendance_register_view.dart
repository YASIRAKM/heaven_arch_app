import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_period.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status_counts.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_display.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_permissions.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_route_query.dart';
import 'package:heavens_architecture/features/attendance/presentation/widgets/attendance_view_tabs.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:heavens_architecture/shared/widgets/module/module_list_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';
import 'package:heavens_architecture/shared/widgets/module/module_records_card.dart';
import 'package:heavens_architecture/shared/widgets/records_table.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The attendance register (React `modules.attendance`, UX 4.4): a daily or
/// weekly view of dated rows with status totals. Data and callbacks only;
/// `AttendanceRegisterPage` binds it.
class AttendanceRegisterView extends StatelessWidget {
  const AttendanceRegisterView({
    required this.records,
    required this.counts,
    required this.period,
    required this.query,
    required this.onViewChanged,
    required this.onStatusChanged,
    required this.onClearFilters,
    required this.onPageChanged,
    required this.onPickDate,
    required this.onOpen,
    required this.onRetry,
    this.onRecord,
    this.onReviewPayroll,
    this.returnContext,
    this.onReturn,
    super.key,
  });

  final AsyncValue<Paged<AttendanceRecord>> records;
  final AsyncValue<AttendanceStatusCounts> counts;

  /// The dates the current view covers, once resolved.
  final AttendancePeriod? period;
  final AttendanceRouteQuery query;
  final ValueChanged<AttendanceView> onViewChanged;
  final ValueChanged<AttendanceStatus?> onStatusChanged;
  final VoidCallback onClearFilters;
  final ValueChanged<int> onPageChanged;
  final VoidCallback onPickDate;
  final ValueChanged<AttendanceRecord> onOpen;
  final VoidCallback onRetry;

  /// Null when the role cannot record attendance.
  final VoidCallback? onRecord;

  /// Null hides the payroll handoff (Owner and Administrator only).
  final VoidCallback? onReviewPayroll;
  final ReturnContext? returnContext;
  final VoidCallback? onReturn;

  @override
  Widget build(BuildContext context) {
    final record = ModuleAction(
      label: 'Record attendance',
      icon: LucideIcons.plus,
      emphasis: ModuleActionEmphasis.primary,
      onPressed: onRecord,
      disabledReason: onRecord == null
          ? AttendancePermissions.recordDeniedReason
          : null,
    );
    final payroll = onReviewPayroll;
    final back = returnContext;
    final returnTap = onReturn;
    return ModuleListScaffold<AttendanceRecord>(
      eyebrow: 'Operations',
      title: 'Attendance',
      subtitle:
          'Daily presence and optional project allocation, ready for weekly review.',
      primaryAction: record,
      secondaryActions: [
        if (payroll != null)
          ModuleAction(
            label: 'Review payroll',
            icon: LucideIcons.arrowRight,
            onPressed: payroll,
          ),
      ],
      views: attendanceViewOptions(
        selected: query.view,
        onChanged: onViewChanged,
        canRecord: onRecord != null,
      ),
      metrics: _metrics(counts.value),
      notices: [
        if (back != null && returnTap != null)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: ReturnLink(returnContext: back, onPressed: returnTap),
          ),
        if (query.employeeId != null || query.projectId != null)
          _ScopeNotice(
            records: records.value?.items ?? const [],
            query: query,
            onClear: onClearFilters,
          ),
        const Callout(
          message:
              'Attendance is not posted to any ledger. Approved payroll uses '
              'it for wages and project labour.',
        ),
      ],
      recordsTitle: _periodTitle(),
      records: records,
      columns: _columns,
      rowKey: (row) => row.id,
      rowActionLabel: 'Open record',
      onRowAction: onOpen,
      onRetry: onRetry,
      toolbarTrailing: OutlinedButton.icon(
        onPressed: onPickDate,
        icon: const Icon(LucideIcons.calendarDays, size: 16),
        label: Text(_dateButtonLabel()),
      ),
      query: ModuleRecordsQuery(
        filters: ModuleOptionSet<AttendanceStatus?>(
          options: [
            const ModuleOption(value: null, label: 'All statuses'),
            for (final status in AttendanceStatus.recordable)
              ModuleOption(value: status, label: status.label),
          ],
          selected: query.status,
          onChanged: onStatusChanged,
        ),
        isFiltered: query.isFiltered,
        onClearFilters: onClearFilters,
        onPageChanged: onPageChanged,
      ),
      emptyCopy: ModuleEmptyCopy(
        emptyTitle: 'No attendance for this period',
        emptyMessage: 'Record attendance for the crew on site.',
        emptyAction: onRecord == null ? null : record,
        noMatchTitle: 'No matching attendance',
        noMatchMessage: 'No rows match this status or scope for the period.',
      ),
    );
  }

  String _periodTitle() {
    final period = this.period;
    if (period == null) return 'Attendance register';
    if (period.isSingleDay) return 'Register · ${formatDate(period.from)}';
    return 'Week · ${formatDate(period.from)} to ${formatDate(period.to)} '
        '(inclusive)';
  }

  String _dateButtonLabel() => query.view.coversWeek
      ? 'Week of ${formatDate(period?.from ?? query.date)}'
      : formatDate(query.date);

  static List<MetricData> _metrics(AttendanceStatusCounts? counts) {
    String value(int? n) => n == null ? '—' : '$n';
    return [
      MetricData(
        label: 'Full day',
        value: value(counts?.fullDay),
        note: 'Rows in this period',
        icon: LucideIcons.calendarCheck,
        tone: MetricTone.positive,
      ),
      MetricData(
        label: 'Half day',
        value: value(counts?.halfDay),
        note: 'Rows in this period',
        icon: LucideIcons.clock,
        tone: MetricTone.warning,
      ),
      MetricData(
        label: 'Absent',
        value: value(counts?.absent),
        note: 'Rows in this period',
        icon: LucideIcons.calendarX,
      ),
      MetricData(
        label: 'Leave',
        value: value(counts?.leave),
        note: 'Rows in this period',
        icon: LucideIcons.sun,
      ),
    ];
  }

  static final _columns = <RecordColumn<AttendanceRecord>>[
    RecordColumn(
      label: 'Employee',
      width: 200,
      cell: (_, r) =>
          Text(r.employeeName, maxLines: 2, overflow: TextOverflow.ellipsis),
    ),
    RecordColumn(
      label: 'Date',
      width: 130,
      cell: (_, r) => Text(formatDate(r.workDate)),
    ),
    RecordColumn(
      label: 'Attendance',
      width: 130,
      cell: (_, r) => StatusBadge(label: r.status.label, tone: r.status.tone),
    ),
    RecordColumn(
      label: 'Payable units',
      width: 120,
      numeric: true,
      cell: (_, r) => Text(r.unitsLabel, textAlign: TextAlign.end),
    ),
    RecordColumn(
      label: 'Overtime',
      width: 160,
      cell: (_, r) => Text(r.overtimeSummary),
    ),
    RecordColumn(
      label: 'Project allocation',
      width: 220,
      cell: (_, r) => Text(
        r.allocationLabel,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    ),
  ];
}

/// Explains a narrowed register (one employee or one project) and offers
/// the way back to everyone.
class _ScopeNotice extends StatelessWidget {
  const _ScopeNotice({
    required this.records,
    required this.query,
    required this.onClear,
  });

  final List<AttendanceRecord> records;
  final AttendanceRouteQuery query;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final employeeId = query.employeeId;
    final projectId = query.projectId;
    final employee = employeeId == null
        ? null
        : records
              .where((r) => r.employeeId == employeeId)
              .firstOrNull
              ?.employeeName;
    final project = projectId == null
        ? null
        : records
              .where((r) => r.projectId == projectId)
              .firstOrNull
              ?.projectName;
    final parts = [
      if (employeeId != null) employee ?? 'one employee',
      if (projectId != null) project ?? 'one project',
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        Callout(message: 'Showing attendance for ${parts.join(' on ')}.'),
        TextButton(onPressed: onClear, child: const Text('Show everyone')),
      ],
    );
  }
}
