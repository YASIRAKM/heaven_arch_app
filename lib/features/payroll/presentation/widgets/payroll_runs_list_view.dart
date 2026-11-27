import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_labels.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_list_query.dart';
import 'package:heavens_architecture/features/payroll/presentation/widgets/payroll_amount_text.dart';
import 'package:heavens_architecture/features/payroll/presentation/widgets/payroll_snapshot_panel.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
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

/// Shared header copy for both payroll list views (`modules.ts` `payroll`).
abstract final class PayrollListCopy {
  static const eyebrow = 'Money';
  static const title = 'Weekly payroll';
  static const subtitle =
      'Generate a weekly snapshot, review allocations, approve, then record '
      'each payout separately.';

  static ModuleOptionSet<PayrollListView> views({
    required PayrollListView selected,
    required ValueChanged<PayrollListView> onChanged,
  }) => ModuleOptionSet<PayrollListView>(
    options: const [
      ModuleOption(value: PayrollListView.runs, label: 'Weekly runs'),
      ModuleOption(value: PayrollListView.deductions, label: 'Deductions'),
    ],
    selected: selected,
    onChanged: onChanged,
  );
}

/// The payroll period list (UX §4.12 "Payroll period selector/list").
/// Data and callbacks only; `PayrollPage` binds it.
class PayrollRunsListView extends StatelessWidget {
  const PayrollRunsListView({
    required this.runs,
    required this.filter,
    required this.onViewChanged,
    required this.onFilterChanged,
    required this.onPageChanged,
    required this.onOpenRun,
    required this.onRetry,
    this.onGenerate,
    this.generateDisabledReason,
    this.handoffWeek,
    this.lookupError,
    this.onReloadLookups,
    this.returnContext,
    this.onReturn,
    super.key,
  });

  final AsyncValue<Paged<PayrollRun>> runs;
  final PayrollRunFilter filter;
  final ValueChanged<PayrollListView> onViewChanged;
  final ValueChanged<PayrollRunFilter> onFilterChanged;
  final ValueChanged<int> onPageChanged;
  final ValueChanged<PayrollRun> onOpenRun;
  final VoidCallback onRetry;

  /// Null when the action is unavailable; see [generateDisabledReason].
  final VoidCallback? onGenerate;
  final String? generateDisabledReason;

  /// A week handed over from Attendance.
  final DateTime? handoffWeek;

  /// Why the generate form's settings could not be loaded.
  final String? lookupError;
  final VoidCallback? onReloadLookups;
  final ReturnContext? returnContext;
  final VoidCallback? onReturn;

  @override
  Widget build(BuildContext context) {
    final generate = ModuleAction(
      label: 'Generate draft',
      icon: LucideIcons.plus,
      emphasis: ModuleActionEmphasis.primary,
      onPressed: onGenerate,
      disabledReason: generateDisabledReason,
    );
    final latest = switch (runs.value?.items) {
      final items? when items.isNotEmpty => items.first,
      _ => null,
    };
    final week = handoffWeek;
    final lookupError = this.lookupError;
    final reload = onReloadLookups;
    return ModuleListScaffold<PayrollRun>(
      eyebrow: PayrollListCopy.eyebrow,
      title: PayrollListCopy.title,
      subtitle: PayrollListCopy.subtitle,
      primaryAction: generate,
      secondaryActions: [
        if (lookupError != null && reload != null)
          ModuleAction(
            label: 'Reload settings',
            icon: LucideIcons.refreshCw,
            onPressed: reload,
          ),
      ],
      views: PayrollListCopy.views(
        selected: PayrollListView.runs,
        onChanged: onViewChanged,
      ),
      metrics: latest == null ? const [] : _metrics(latest),
      notices: [
        if (returnContext case final back?)
          if (onReturn case final returnTap?)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: ReturnLink(returnContext: back, onPressed: returnTap),
            ),
        if (week != null)
          Callout(
            message:
                'Payroll opened from Attendance for the week containing '
                '${formatDate(week)}. Review or generate that week; approval '
                'and payment remain separate steps.',
          ),
        if (lookupError != null)
          Callout(
            message: 'Payroll settings could not be loaded. $lookupError',
            tone: CalloutTone.warning,
          ),
        const Callout(
          message:
              'Approval is not a payment. Marking a payment paid records its '
              'net pay as a cashbook outflow and debits its labour to the '
              'projects worked.',
        ),
      ],
      extras: latest == null
          ? null
          : PayrollSnapshotPanel(run: latest, onOpen: () => onOpenRun(latest)),
      recordsTitle: 'Payroll runs',
      records: runs,
      onRetry: onRetry,
      columns: _columns,
      rowKey: (run) => run.id,
      rowActionLabel: 'Review run',
      onRowAction: onOpenRun,
      mediumLayout: RecordsMediumLayout.table,
      query: ModuleRecordsQuery(
        filters: ModuleOptionSet<PayrollRunFilter>(
          options: const [
            ModuleOption(value: PayrollRunFilter.all, label: 'All runs'),
            ModuleOption(value: PayrollRunFilter.draft, label: 'Draft'),
            ModuleOption(
              value: PayrollRunFilter.approved,
              label: 'Approved / unpaid',
            ),
            ModuleOption(value: PayrollRunFilter.paid, label: 'Paid'),
            ModuleOption(value: PayrollRunFilter.cancelled, label: 'Cancelled'),
          ],
          selected: filter,
          onChanged: onFilterChanged,
        ),
        isFiltered: filter != PayrollRunFilter.all,
        onClearFilters: () => onFilterChanged(PayrollRunFilter.all),
        onPageChanged: onPageChanged,
      ),
      emptyCopy: ModuleEmptyCopy(
        emptyTitle: 'No payroll runs yet',
        emptyMessage:
            'Generate a week once attendance is recorded in Operations. '
            'Employees and their pay settings come from People.',
        emptyAction: generate,
        noMatchTitle: 'No runs with this status',
        noMatchMessage: 'Try another status, or show all runs.',
      ),
    );
  }

  static List<MetricData> _metrics(PayrollRun latest) => [
    MetricData(
      label: 'Latest week',
      value: formatDate(latest.weekStart),
      note: 'to ${formatDate(latest.weekEnd)} · inclusive',
      icon: LucideIcons.calendarDays,
    ),
    MetricData(
      label: 'Net pay',
      value: formatMoneyCompact(latest.totalNetPay),
      note: latest.status.label,
      icon: LucideIcons.walletCards,
    ),
    MetricData(
      label: 'Payments paid',
      value: '${latest.paidCount} of ${latest.paymentCount}',
      note: 'Each payment is paid separately',
      icon: LucideIcons.circleCheck,
      tone: latest.paymentCount > 0 && latest.paidCount == latest.paymentCount
          ? MetricTone.positive
          : MetricTone.neutral,
    ),
  ];

  static final _columns = <RecordColumn<PayrollRun>>[
    RecordColumn(
      label: 'Week',
      width: 250,
      cell: (_, run) => Text(PayrollFormat.week(run.weekStart, run.weekEnd)),
    ),
    RecordColumn(
      label: 'Status',
      width: 170,
      cell: (_, run) =>
          StatusBadge(label: run.status.label, tone: run.status.tone),
    ),
    RecordColumn(
      label: 'Payments',
      width: 110,
      cell: (_, run) => Text('${run.paidCount} of ${run.paymentCount} paid'),
    ),
    RecordColumn(
      label: 'Regular pay',
      width: 130,
      numeric: true,
      cell: (_, run) => PayrollAmountText(run.totalRegularPay),
    ),
    RecordColumn(
      label: 'Overtime pay',
      width: 120,
      numeric: true,
      cell: (_, run) => PayrollAmountText(run.totalOtPay),
    ),
    RecordColumn(
      label: 'Advances / deductions',
      width: 160,
      numeric: true,
      cell: (_, run) => PayrollAmountText(
        run.totalAdvances + run.totalDeductions,
        negate: true,
      ),
    ),
    RecordColumn(
      label: 'Net pay',
      width: 130,
      numeric: true,
      cell: (_, run) => PayrollAmountText(run.totalNetPay, emphasize: true),
    ),
  ];
}
