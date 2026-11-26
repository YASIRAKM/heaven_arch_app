import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee.dart';
import 'package:heavens_architecture/features/people/presentation/models/employee_display.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:heavens_architecture/shared/widgets/module/profile_summary_card.dart';
import 'package:heavens_architecture/shared/widgets/module/record_detail_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Employee detail (UX §4.3): identity and contact, employment, pay settings
/// and notes, with links to the employee's attendance and to payroll.
class EmployeeDetailView extends StatelessWidget {
  const EmployeeDetailView({
    required this.employee,
    required this.onRetry,
    required this.onBack,
    this.returnContext,
    this.onReturn,
    this.onEdit,
    this.onArchive,
    this.onOpenAttendance,
    this.onOpenPayroll,
    super.key,
  });

  final AsyncValue<Employee> employee;
  final VoidCallback onRetry;

  /// Back to the directory; offered instead of retry when the record is
  /// missing or not accessible.
  final VoidCallback onBack;
  final ReturnContext? returnContext;
  final VoidCallback? onReturn;

  /// Null hides the action (the role cannot edit or archive).
  final VoidCallback? onEdit;
  final VoidCallback? onArchive;
  final VoidCallback? onOpenAttendance;
  final VoidCallback? onOpenPayroll;

  @override
  Widget build(BuildContext context) {
    return RecordDetailScaffold<Employee>(
      record: employee,
      onRetry: onRetry,
      onBack: onBack,
      backLabel: 'Back to People & crew',
      builder: (context, e, status) => RecordDetailLayout(
        eyebrow: 'Operations · Employee',
        title: e.fullName,
        subtitle: e.role,
        status: StatusBadge(label: e.statusLabel, tone: e.statusTone),
        isRefreshing: status.isRefreshing,
        refreshError: status.error == null
            ? null
            : asyncErrorMessage(status.error),
        returnContext: returnContext,
        onReturn: onReturn,
        actions: _actions(),
        summary: ProfileSummaryCard(
          kicker: 'Employee profile',
          title: e.fullName,
          subtitle: [e.role, e.phone].whereType<String>().join(' · '),
          status: StatusBadge(label: e.statusLabel, tone: e.statusTone),
        ),
        notices: [
          if (!e.isActive)
            const Callout(
              message:
                  'This employee is inactive. Attendance history stays '
                  'visible. Archiving would hide it and cannot be undone.',
            ),
          const Callout(
            message:
                'Rate changes apply to future payroll only. Generated payroll '
                'keeps the rates it was created with.',
          ),
        ],
        sections: [
          SurfaceCard(
            title: 'Identity & contact',
            child: DetailFieldList(
              layout: DetailFieldLayout.grid,
              fields: [
                DetailField(label: 'Full name', value: e.fullName),
                DetailField(label: 'Role / designation', value: e.role),
                DetailField(label: 'Phone', value: e.phone),
                DetailField(label: 'Email', value: e.email),
              ],
            ),
          ),
          SurfaceCard(
            title: 'Employment',
            child: DetailFieldList(
              layout: DetailFieldLayout.grid,
              fields: [
                DetailField(
                  label: 'Joining date',
                  value: formatDate(e.joiningDate),
                ),
                DetailField(label: 'Status', value: e.statusLabel),
                DetailField(label: 'Wage type', value: e.wageTypeLabel),
                DetailField(
                  label: 'Last updated',
                  value: formatDateTime(e.updatedAtUtc),
                ),
              ],
            ),
          ),
          SurfaceCard(
            title: 'Pay settings',
            footnote:
                'Effective daily rate and open advances are calculated by the '
                'server.',
            child: DetailFieldList(
              fields: [
                DetailField(label: 'Daily wage', value: _money(e.dailyRate)),
                DetailField(
                  label: 'Monthly salary',
                  value: _money(e.monthlySalary),
                ),
                DetailField(
                  label: 'Effective daily rate',
                  value: _money(e.effectiveDailyRate),
                ),
                DetailField(label: 'Overtime basis', value: e.overtimeSummary),
                DetailField(label: 'Payee details', value: e.payeeDetails),
                DetailField(
                  label: 'Open advances',
                  value: _money(e.openAdvances),
                ),
              ],
            ),
          ),
          SurfaceCard(
            title: 'Notes',
            child: DetailFieldList(
              fields: [DetailField(label: 'Notes', value: e.notes)],
            ),
          ),
        ],
      ),
    );
  }

  List<ModuleAction> _actions() {
    final edit = onEdit;
    final archive = onArchive;
    final attendance = onOpenAttendance;
    final payroll = onOpenPayroll;
    return [
      if (attendance != null)
        ModuleAction(
          label: 'View attendance',
          icon: LucideIcons.calendarDays,
          onPressed: attendance,
        ),
      if (payroll != null)
        ModuleAction(
          label: 'Open payroll',
          icon: LucideIcons.wallet,
          onPressed: payroll,
        ),
      if (archive != null)
        ModuleAction(
          label: 'Deactivate & archive',
          icon: LucideIcons.archive,
          emphasis: ModuleActionEmphasis.quiet,
          onPressed: archive,
        ),
      if (edit != null)
        ModuleAction(
          label: 'Edit employee',
          icon: LucideIcons.pencil,
          emphasis: ModuleActionEmphasis.primary,
          onPressed: edit,
        ),
    ];
  }
}

String _money(Decimal amount) => formatMoney(amount);
