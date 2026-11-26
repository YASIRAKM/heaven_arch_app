import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_enums.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/domain/entities/employee_advance.dart';
import 'package:heavens_architecture/features/advances/presentation/widgets/advance_labels.dart';
import 'package:heavens_architecture/features/advances/presentation/widgets/advance_view_parts.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_list_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';
import 'package:heavens_architecture/shared/widgets/module/module_records_card.dart';
import 'package:heavens_architecture/shared/widgets/records_table.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Callbacks of the employee advances flow. A null optional callback
/// disables its action.
@immutable
final class EmployeeAdvancesActions {
  const EmployeeAdvancesActions({
    required this.onFlowChanged,
    required this.onStatusChanged,
    required this.onChooseEmployee,
    required this.onOpen,
    required this.onRetry,
    this.onPay,
    this.payDisabledReason,
    this.onReturn,
    this.returnLabel,
  });

  final ValueChanged<AdvanceFlow> onFlowChanged;

  /// Null shows every status.
  final ValueChanged<AdvanceStatus?> onStatusChanged;
  final VoidCallback onChooseEmployee;
  final ValueChanged<EmployeeAdvance> onOpen;
  final VoidCallback onRetry;
  final VoidCallback? onPay;
  final String? payDisabledReason;
  final VoidCallback? onReturn;
  final String? returnLabel;
}

/// Advances, "Employee advances" view (React `modules.advances.views
/// ['Employee advances']`): salary advances of one employee. Each is a
/// cashbook outflow and employee balance that payroll recovers; never
/// project credit (UX §4.10).
class EmployeeAdvancesView extends StatelessWidget {
  const EmployeeAdvancesView({
    required this.actions,
    required this.canView,
    this.employee,
    this.advances,
    this.status,
    super.key,
  });

  /// False when the role may not read employee advances (Owner and
  /// Administrator only); nothing is requested then.
  final bool canView;

  /// Null until an employee is chosen.
  final AsyncValue<AdvanceEmployee>? employee;

  /// Null until an employee is chosen.
  final AsyncValue<List<EmployeeAdvance>>? advances;
  final AdvanceStatus? status;
  final EmployeeAdvancesActions actions;

  static const _filters = <ModuleOption<AdvanceStatus?>>[
    ModuleOption(value: null, label: 'All records'),
    ModuleOption(value: AdvanceStatus.open, label: 'Outstanding'),
    ModuleOption(value: AdvanceStatus.recovered, label: 'Recovered'),
    ModuleOption(value: AdvanceStatus.cancelled, label: 'Cancelled'),
  ];

  @override
  Widget build(BuildContext context) {
    final a = actions;
    final person = employee?.value;
    final status = this.status;
    final pay = ModuleAction(
      label: 'Issue employee advance',
      icon: LucideIcons.plus,
      emphasis: ModuleActionEmphasis.primary,
      onPressed: a.onPay,
      disabledReason: a.onPay == null ? a.payDisabledReason : null,
    );
    return ModuleListScaffold<EmployeeAdvance>(
      eyebrow: 'Money',
      title: 'Advances',
      subtitle:
          'Client cash received and employee salary advances stay in separate '
          'flows.',
      primaryAction: pay,
      secondaryActions: [
        if (a.onReturn case final onReturn?)
          ModuleAction(
            label: 'Back to ${a.returnLabel ?? 'previous view'}',
            icon: LucideIcons.arrowLeft,
            emphasis: ModuleActionEmphasis.quiet,
            onPressed: onReturn,
          ),
      ],
      views: advanceFlowOptions(
        selected: AdvanceFlow.employee,
        onChanged: a.onFlowChanged,
      ),
      metrics: [
        MetricData(
          label: 'Employee outstanding',
          value: person == null ? '—' : formatMoneyCompact(person.openAdvances),
          note: 'Recovered through payroll',
          icon: LucideIcons.handCoins,
          tone: MetricTone.warning,
        ),
        const MetricData(
          label: 'Distinct ledgers',
          value: '2',
          note: 'Never cross-net balances',
          icon: LucideIcons.split,
        ),
      ],
      notices: [
        const Callout(
          message:
              'An employee advance is a cash outflow and employee balance, not '
              'project credit. Payroll generated for a week ending on or after '
              'the issue date deducts it; it is recovered once that payroll '
              'payment is marked paid.',
        ),
        if (!canView)
          const Callout(
            tone: CalloutTone.warning,
            message:
                'Only an owner or administrator can see and issue employee '
                'salary advances.',
          ),
        if (person != null && !person.isActive)
          const Callout(
            tone: CalloutTone.warning,
            message:
                'This employee is inactive and cannot receive a new advance. '
                'Payroll is not generated for inactive employees, so an open '
                'advance not already in a payroll payment is only cleared by '
                'cancelling it.',
          ),
      ],
      extras: canView
          ? _EmployeePanel(employee: employee, onChoose: a.onChooseEmployee)
          : null,
      recordsTitle: 'Employee salary advances',
      records: singlePage(
        canView ? advances : null,
        (r) => status == null || r.status == status,
      ),
      onRetry: a.onRetry,
      columns: _columns,
      rowKey: (r) => r.id,
      rowActionLabel: 'View advance',
      onRowAction: a.onOpen,
      query: ModuleRecordsQuery(
        filters: canView
            ? ModuleOptionSet<AdvanceStatus?>(
                options: _filters,
                selected: status,
                onChanged: a.onStatusChanged,
              )
            : null,
        isFiltered: status != null,
        onClearFilters: () => a.onStatusChanged(null),
      ),
      emptyCopy: ModuleEmptyCopy(
        emptyTitle: !canView
            ? 'Not available for your role'
            : (employee == null ? 'Choose an employee' : 'No advances yet'),
        emptyMessage: !canView
            ? 'Employee advances are visible to owners and administrators.'
            : (employee == null
                  ? 'Salary advances are kept per employee. Choose an '
                        'employee to see them. Only an active employee can '
                        'receive a new advance.'
                  : 'Advances paid to this employee appear here.'),
        emptyAction: !canView
            ? null
            : (employee == null
                  ? ModuleAction(
                      label: 'Choose employee',
                      icon: LucideIcons.userSearch,
                      onPressed: a.onChooseEmployee,
                    )
                  : (a.onPay == null ? null : pay)),
        noMatchTitle: 'No matching advances',
        noMatchMessage: 'No advances have this status.',
      ),
    );
  }

  static final _columns = <RecordColumn<EmployeeAdvance>>[
    RecordColumn(
      label: 'Issue date',
      width: 130,
      cell: (_, r) => Text(formatDate(r.advanceDate)),
    ),
    RecordColumn(
      label: 'Reason',
      width: 220,
      cell: (_, r) =>
          Text(r.reason ?? '—', maxLines: 2, overflow: TextOverflow.ellipsis),
    ),
    RecordColumn(
      label: 'Payroll recovery',
      width: 170,
      cell: (_, r) => Text(r.payrollRecoveryShort),
    ),
    RecordColumn(
      label: 'Amount',
      width: 150,
      numeric: true,
      cell: (_, r) => Text(formatMoney(r.amount)),
    ),
    RecordColumn(
      label: 'Status',
      width: 130,
      cell: (_, r) => StatusBadge(label: r.status.label, tone: r.status.tone),
    ),
  ];
}

class _EmployeePanel extends StatelessWidget {
  const _EmployeePanel({required this.employee, required this.onChoose});

  final AsyncValue<AdvanceEmployee>? employee;
  final VoidCallback onChoose;

  @override
  Widget build(BuildContext context) {
    final person = employee?.value;
    final failed = employee != null && person == null && employee!.hasError;
    return AdvancePartyPanel(
      title: 'Employee',
      name: person?.fullName,
      details: [
        if (person != null) ...[
          ?person.role,
          if (person.isActive) 'Active' else 'Inactive',
        ],
      ],
      emptyMessage: failed
          ? 'This employee could not be loaded. They may not exist or you may '
                'not have access.'
          : (employee == null ? 'No employee chosen.' : 'Loading employee…'),
      chooseAction: ModuleAction(
        label: person == null ? 'Choose employee' : 'Change employee',
        icon: LucideIcons.userSearch,
        onPressed: onChoose,
      ),
    );
  }
}
