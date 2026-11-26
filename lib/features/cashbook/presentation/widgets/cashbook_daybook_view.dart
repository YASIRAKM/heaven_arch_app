import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_direction_view.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_entry_view_data.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_filter.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_labels.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_summary_view_data.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_tab.dart';
import 'package:heavens_architecture/features/cashbook/presentation/widgets/cashbook_balance_panel.dart';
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

/// The daybook: period balance, per-account figures and chronological cash
/// movements (React `ModuleDataPage` for `cashbook` with `CashbookPreview`).
///
/// A View: data and callbacks only. A null action callback disables the
/// action and shows its reason.
class CashbookDaybookView extends StatelessWidget {
  const CashbookDaybookView({
    required this.views,
    required this.entries,
    required this.summary,
    required this.filter,
    required this.onFilterChanged,
    required this.search,
    required this.onSearchChanged,
    required this.periodLabel,
    required this.onPickPeriod,
    required this.accountOptions,
    required this.selectedAccountId,
    required this.onAccountChanged,
    required this.onOpenEntry,
    this.onRecordMovement,
    this.recordDisabledReason,
    this.onTransfer,
    this.transferDisabledReason,
    this.onReconcileShown,
    this.reconcileDisabledReason,
    this.onRetry,
    this.returnContext,
    this.onReturn,
    super.key,
  });

  /// Daybook and Accounts.
  final ModuleOptionSet<CashbookTab> views;

  /// The filtered movements of the period, as one page.
  final AsyncValue<Paged<CashEntryViewData>> entries;

  /// The latest period totals, or null before the first load.
  final CashbookSummaryViewData? summary;
  final CashbookFilter filter;
  final ValueChanged<CashbookFilter> onFilterChanged;
  final String search;
  final ValueChanged<String> onSearchChanged;

  /// The period shown on the period button, such as "01 Oct – 31 Oct 2026".
  final String periodLabel;
  final VoidCallback onPickPeriod;

  /// "All accounts" (value null) followed by each account.
  final List<ModuleOption<String?>> accountOptions;
  final String? selectedAccountId;
  final ValueChanged<String?> onAccountChanged;
  final ValueChanged<CashEntryViewData> onOpenEntry;
  final VoidCallback? onRecordMovement;
  final String? recordDisabledReason;
  final VoidCallback? onTransfer;
  final String? transferDisabledReason;

  /// Marks every shown movement reconciled. Offered only on the
  /// Unreconciled filter.
  final VoidCallback? onReconcileShown;
  final String? reconcileDisabledReason;
  final VoidCallback? onRetry;

  /// Set when another module handed off here to show a payment's cash
  /// movement (React "View payment source" from vendors, payroll and
  /// advances), so the user can go back to it.
  final ReturnContext? returnContext;
  final VoidCallback? onReturn;

  @override
  Widget build(BuildContext context) {
    final summary = this.summary;
    final back = returnContext;
    final onReturn = this.onReturn;
    final record = ModuleAction(
      label: 'Record cash movement',
      icon: LucideIcons.plus,
      emphasis: ModuleActionEmphasis.primary,
      onPressed: onRecordMovement,
      disabledReason: recordDisabledReason,
    );
    return ModuleListScaffold<CashEntryViewData>(
      eyebrow: 'Money',
      title: 'Cashbook & daybook',
      subtitle:
          'Chronological real-cash movements, distinct from project credit '
          'and vendor payable.',
      primaryAction: record,
      secondaryActions: [
        if (filter == CashbookFilter.unreconciled)
          ModuleAction(
            label: 'Mark shown reconciled',
            icon: LucideIcons.checkCheck,
            onPressed: onReconcileShown,
            disabledReason: reconcileDisabledReason,
          ),
        ModuleAction(
          label: 'Transfer between accounts',
          icon: LucideIcons.arrowLeftRight,
          onPressed: onTransfer,
          disabledReason: transferDisabledReason,
        ),
      ],
      views: views,
      metrics: summary == null ? const [] : cashbookMetrics(summary),
      notices: [
        if (back != null && onReturn != null)
          ReturnLink(returnContext: back, onPressed: onReturn),
        const Callout(
          message:
              'Only actual cash movements appear here. Quotation approval, '
              'bill posting and payroll approval alone are not cash events.',
        ),
      ],
      extras: summary == null ? null : CashbookBalancePanel(summary: summary),
      recordsTitle: 'Movements',
      records: entries,
      columns: _columns(),
      rowKey: (entry) => entry.id,
      rowActionLabel: 'View source',
      onRowAction: onOpenEntry,
      mediumLayout: RecordsMediumLayout.table,
      onRetry: onRetry,
      toolbarTrailing: _PeriodAndAccount(
        periodLabel: periodLabel,
        onPickPeriod: onPickPeriod,
        accountOptions: accountOptions,
        selectedAccountId: selectedAccountId,
        onAccountChanged: onAccountChanged,
      ),
      query: ModuleRecordsQuery(
        search: search,
        searchHint: 'Search description, account or source',
        onSearchChanged: onSearchChanged,
        filters: ModuleOptionSet<CashbookFilter>(
          options: [
            for (final value in CashbookFilter.values)
              ModuleOption(value: value, label: value.label),
          ],
          selected: filter,
          onChanged: onFilterChanged,
        ),
        isFiltered: search.trim().isNotEmpty || filter != CashbookFilter.all,
        onClearFilters: () {
          onSearchChanged('');
          onFilterChanged(CashbookFilter.all);
        },
      ),
      emptyCopy: ModuleEmptyCopy(
        emptyTitle: 'No cash movements in this period',
        emptyMessage:
            'Receipts and payments recorded in other modules, and manual '
            'entries, appear here in date order.',
        emptyAction: record,
        noMatchTitle: 'No matching movements',
        noMatchMessage:
            'No movements match this search or filter. Try another view.',
      ),
    );
  }

  List<RecordColumn<CashEntryViewData>> _columns() => [
    RecordColumn(
      label: 'Date',
      width: 120,
      cell: (_, entry) => Text(formatDate(entry.date)),
    ),
    RecordColumn(
      label: 'Description',
      width: 240,
      cell: (_, entry) => _Description(entry: entry),
    ),
    RecordColumn(
      label: 'Account',
      width: 150,
      cell: (_, entry) => Text(
        entry.accountName,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    ),
    RecordColumn(
      label: 'Source',
      width: 160,
      cell: (_, entry) => Text(
        entry.sourceLabel,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    ),
    RecordColumn(
      label: 'Inflow',
      width: 130,
      numeric: true,
      cell: (_, entry) => _Amount(
        entry: entry,
        shown: entry.direction == CashDirectionView.inflow,
      ),
    ),
    RecordColumn(
      label: 'Outflow',
      width: 130,
      numeric: true,
      cell: (_, entry) => _Amount(
        entry: entry,
        shown: entry.direction == CashDirectionView.outflow,
      ),
    ),
    RecordColumn(
      label: 'Reconciled',
      width: 140,
      cell: (_, entry) {
        final badge = reconciliationBadge(isReconciled: entry.isReconciled);
        return StatusBadge(label: badge.label, tone: badge.tone);
      },
    ),
  ];
}

/// The four period figures, as the prototype's metric cards.
List<MetricData> cashbookMetrics(CashbookSummaryViewData summary) => [
  MetricData(
    label: 'Opening balance',
    value: formatMoneyCompact(summary.opening),
    note: formatDate(summary.from),
    icon: LucideIcons.bookOpen,
  ),
  MetricData(
    label: 'Inflows',
    value: formatMoneyCompact(summary.inflows),
    note: 'Actual receipts',
    icon: LucideIcons.arrowDownLeft,
    tone: MetricTone.positive,
  ),
  MetricData(
    label: 'Outflows',
    value: formatMoneyCompact(summary.outflows),
    note: 'Actual payments',
    icon: LucideIcons.arrowUpRight,
  ),
  MetricData(
    label: 'Closing balance',
    value: formatMoneyCompact(summary.closing),
    note: 'Opening + inflows − outflows',
    icon: LucideIcons.wallet,
  ),
];

class _Description extends StatelessWidget {
  const _Description({required this.entry});

  final CashEntryViewData entry;

  @override
  Widget build(BuildContext context) {
    final note = entry.isReversal
        ? 'Reversal entry'
        : entry.isReversed
        ? 'Reversed'
        : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(entry.description, maxLines: 2, overflow: TextOverflow.ellipsis),
        if (note != null)
          Text(
            note,
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}

class _Amount extends StatelessWidget {
  const _Amount({required this.entry, required this.shown});

  final CashEntryViewData entry;
  final bool shown;

  @override
  Widget build(BuildContext context) {
    return Text(
      shown ? formatMoney(entry.amount) : '—',
      textAlign: TextAlign.right,
      style: AppTypography.amount.copyWith(
        color: shown
            ? context.colorScheme.onSurface
            : context.colorScheme.onSurfaceVariant,
      ),
    );
  }
}

class _PeriodAndAccount extends StatelessWidget {
  const _PeriodAndAccount({
    required this.periodLabel,
    required this.onPickPeriod,
    required this.accountOptions,
    required this.selectedAccountId,
    required this.onAccountChanged,
  });

  final String periodLabel;
  final VoidCallback onPickPeriod;
  final List<ModuleOption<String?>> accountOptions;
  final String? selectedAccountId;
  final ValueChanged<String?> onAccountChanged;

  @override
  Widget build(BuildContext context) {
    final selected = accountOptions.indexWhere(
      (o) => o.value == selectedAccountId,
    );
    final accountLabel = selected < 0
        ? 'All accounts'
        : accountOptions[selected].label;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        OutlinedButton.icon(
          key: const ValueKey('cashbook-period'),
          onPressed: onPickPeriod,
          icon: const Icon(LucideIcons.calendarDays, size: 15),
          label: Text('Period: $periodLabel'),
        ),
        MenuAnchor(
          menuChildren: [
            for (final (index, option) in accountOptions.indexed)
              MenuItemButton(
                key: ValueKey('cashbook-account-$index'),
                leadingIcon: Icon(
                  index == selected ? LucideIcons.check : null,
                  size: 15,
                ),
                onPressed: () => onAccountChanged(option.value),
                child: Text(option.label),
              ),
          ],
          builder: (context, controller, _) => OutlinedButton.icon(
            key: const ValueKey('cashbook-account'),
            onPressed: () =>
                controller.isOpen ? controller.close() : controller.open(),
            icon: const Icon(LucideIcons.landmark, size: 15),
            label: Text('Account: $accountLabel'),
          ),
        ),
      ],
    );
  }
}
