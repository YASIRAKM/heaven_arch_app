import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_display.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:heavens_architecture/shared/widgets/module/record_detail_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// One attendance row (UX 4.4 record detail): the day, overtime with its
/// unit, the project allocation and the audit timestamps.
class AttendanceDetailView extends StatelessWidget {
  const AttendanceDetailView({
    required this.record,
    required this.onRetry,
    required this.onBack,
    this.returnContext,
    this.onReturn,
    this.onEdit,
    this.onOpenEmployee,
    super.key,
  });

  final AsyncValue<AttendanceRecord> record;
  final VoidCallback onRetry;

  /// Back to the register; offered instead of retry when the row is missing
  /// or outside the caller's assigned projects.
  final VoidCallback onBack;
  final ReturnContext? returnContext;
  final VoidCallback? onReturn;

  /// Null hides the action (the role cannot edit attendance).
  final VoidCallback? onEdit;
  final VoidCallback? onOpenEmployee;

  @override
  Widget build(BuildContext context) {
    final edit = onEdit;
    final employee = onOpenEmployee;
    return RecordDetailScaffold<AttendanceRecord>(
      record: record,
      onRetry: onRetry,
      onBack: onBack,
      backLabel: 'Back to Attendance',
      builder: (context, r, status) => RecordDetailLayout(
        eyebrow: 'Operations · Attendance',
        title: r.employeeName,
        subtitle: formatDate(r.workDate),
        status: StatusBadge(label: r.status.label, tone: r.status.tone),
        isRefreshing: status.isRefreshing,
        refreshError: status.error == null
            ? null
            : asyncErrorMessage(status.error),
        returnContext: returnContext,
        onReturn: onReturn,
        actions: [
          if (employee != null)
            ModuleAction(
              label: 'Open employee',
              icon: LucideIcons.hardHat,
              onPressed: employee,
            ),
          if (edit != null)
            ModuleAction(
              label: 'Edit attendance',
              icon: LucideIcons.pencil,
              emphasis: ModuleActionEmphasis.primary,
              onPressed: edit,
            ),
        ],
        notices: const [
          Callout(
            message:
                'Edits are audited. A row covered by an approved or paid '
                'payroll run cannot be changed.',
          ),
        ],
        sections: [
          SurfaceCard(
            title: 'Day',
            child: DetailFieldList(
              fields: [
                DetailField(label: 'Employee', value: r.employeeName),
                DetailField(label: 'Date', value: formatDate(r.workDate)),
                DetailField(label: 'Attendance', value: r.status.label),
                DetailField(label: 'Payable units', value: r.unitsLabel),
              ],
            ),
          ),
          SurfaceCard(
            title: 'Overtime & allocation',
            child: DetailFieldList(
              fields: [
                DetailField(
                  label: 'Overtime hours',
                  value: r.overtimeHours.toString(),
                ),
                DetailField(
                  label: 'Overtime shifts',
                  value: r.overtimeShifts.toString(),
                ),
                DetailField(
                  label: 'Project allocation',
                  value: r.allocationLabel,
                ),
                DetailField(label: 'Note', value: r.note),
              ],
            ),
          ),
          SurfaceCard(
            title: 'Record history',
            footnote: 'Payable units are set by the server from the status.',
            child: DetailFieldList(
              fields: [
                DetailField(
                  label: 'Recorded',
                  value: formatDateTime(r.createdAtUtc),
                ),
                DetailField(
                  label: 'Last changed',
                  value: formatDateTime(r.updatedAtUtc),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
