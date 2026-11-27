import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_matrix.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_period.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_permissions.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_route_query.dart';
import 'package:heavens_architecture/features/attendance/presentation/widgets/attendance_matrix_grid.dart';
import 'package:heavens_architecture/features/attendance/presentation/widgets/attendance_view_tabs.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/empty_state.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:heavens_architecture/shared/widgets/module/module_page_frame.dart';
import 'package:heavens_architecture/shared/widgets/module/module_tab_bar.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/page_header.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The weekly matrix (UX 4.4 "weekly matrix/totals"): employees by day for
/// one business week, with each employee's and each day's payable units.
/// Data and callbacks only; `AttendanceMatrixPage` binds it.
class AttendanceMatrixView extends StatelessWidget {
  const AttendanceMatrixView({
    required this.matrix,
    required this.period,
    required this.query,
    required this.onViewChanged,
    required this.onPreviousWeek,
    required this.onNextWeek,
    required this.onPickDate,
    required this.onOpenRecord,
    required this.onClearScope,
    required this.onRetry,
    this.onRecord,
    this.onReviewPayroll,
    this.scopeLabel,
    this.returnContext,
    this.onReturn,
    super.key,
  });

  final AsyncValue<AttendanceMatrix> matrix;

  /// The week shown, once the business week start is known.
  final AttendancePeriod? period;
  final AttendanceRouteQuery query;
  final ValueChanged<AttendanceView> onViewChanged;
  final VoidCallback onPreviousWeek;
  final VoidCallback onNextWeek;
  final VoidCallback onPickDate;
  final ValueChanged<AttendanceRecord> onOpenRecord;
  final VoidCallback onClearScope;
  final VoidCallback onRetry;

  /// Null when the role cannot record attendance.
  final VoidCallback? onRecord;

  /// Null hides the payroll handoff (Owner and Administrator only).
  final VoidCallback? onReviewPayroll;

  /// Name of the filtered employee or project when the matrix is scoped.
  final String? scopeLabel;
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
    final data = matrix.value;
    return ModulePageFrame(
      header: [
        PageHeader(
          eyebrow: 'Operations',
          title: 'Attendance',
          subtitle:
              'Daily presence and optional project allocation, ready for '
              'weekly review.',
          actions: [ModuleActionButton(action: record)],
        ),
        ModuleTabBar(
          options: attendanceViewOptions(
            selected: AttendanceView.matrix,
            onChanged: onViewChanged,
            canRecord: onRecord != null,
          ),
          semanticLabel: 'Attendance views',
        ),
        if (back != null && returnTap != null)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: ReturnLink(returnContext: back, onPressed: returnTap),
          ),
        if (query.employeeId != null || query.projectId != null)
          _MatrixScopeNotice(scopeLabel: scopeLabel, onClear: onClearScope),
        if (data != null && !data.isComplete)
          Callout(
            tone: CalloutTone.warning,
            message:
                'This week has ${data.totalCount} attendance rows, more than '
                'the matrix reads at once, so some days and totals are '
                'missing. Narrow it to one project or employee to see every '
                'row.',
          ),
        const Callout(
          message:
              'Units are the payable units the server recorded for each day. '
              'Attendance is not posted to any ledger.',
        ),
        _WeekBar(
          label: 'Week of ${formatDate(period?.from ?? query.date)}',
          onPrevious: onPreviousWeek,
          onNext: onNextWeek,
          onPickDate: onPickDate,
        ),
      ],
      body: SurfaceCard(
        title: _title(),
        subtitle: data == null ? null : _summary(data),
        trailing: payroll == null
            ? null
            : TextButton.icon(
                onPressed: payroll,
                icon: const Icon(LucideIcons.arrowRight, size: 16),
                label: const Text('Review payroll for this week'),
              ),
        fillHeight: true,
        child: AsyncValueView<AttendanceMatrix>(
          value: matrix,
          onRetry: onRetry,
          loadingMessage: 'Loading the weekly matrix',
          errorTitle: 'Could not load the weekly matrix',
          data: (context, value, _) => value.isEmpty
              ? EmptyState(
                  icon: LucideIcons.calendarDays,
                  title: 'No attendance for this week',
                  message: onRecord == null
                      ? 'Nothing has been recorded for this week yet.'
                      : 'Record attendance for the crew on site.',
                )
              : AttendanceMatrixGrid(matrix: value, onOpen: onOpenRecord),
        ),
      ),
    );
  }

  String _title() {
    final period = this.period;
    if (period == null) return 'Weekly matrix';
    return 'Week · ${formatDate(period.from)} to ${formatDate(period.to)} '
        '(inclusive)';
  }

  static String _summary(AttendanceMatrix matrix) {
    final people = matrix.rows.length;
    return '$people employee${people == 1 ? '' : 's'} · '
        '${matrix.totalUnits} payable units';
  }
}

/// Previous week, the week's date picker and next week.
class _WeekBar extends StatelessWidget {
  const _WeekBar({
    required this.label,
    required this.onPrevious,
    required this.onNext,
    required this.onPickDate,
  });

  final String label;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onPickDate;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        IconButton.outlined(
          onPressed: onPrevious,
          tooltip: 'Previous week',
          icon: const Icon(LucideIcons.chevronLeft, size: 18),
        ),
        OutlinedButton.icon(
          onPressed: onPickDate,
          icon: const Icon(LucideIcons.calendarDays, size: 16),
          label: Text(label),
        ),
        IconButton.outlined(
          onPressed: onNext,
          tooltip: 'Next week',
          icon: const Icon(LucideIcons.chevronRight, size: 18),
        ),
      ],
    );
  }
}

/// A matrix narrowed to one employee or project, with the way back to all.
class _MatrixScopeNotice extends StatelessWidget {
  const _MatrixScopeNotice({required this.scopeLabel, required this.onClear});

  final String? scopeLabel;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final label = scopeLabel;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        Callout(
          message: label == null
              ? 'This matrix is narrowed to one employee or project.'
              : 'This matrix is narrowed to $label.',
        ),
        TextButton(onPressed: onClear, child: const Text('Show everyone')),
      ],
    );
  }
}
