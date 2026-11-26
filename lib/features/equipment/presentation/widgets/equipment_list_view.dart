import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_enums.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/overhead_period_total.dart';
import 'package:heavens_architecture/features/equipment/presentation/equipment_labels.dart';
import 'package:heavens_architecture/features/equipment/presentation/models/equipment_counts.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/load_notice.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_list_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';
import 'package:heavens_architecture/shared/widgets/module/module_records_card.dart';
import 'package:heavens_architecture/shared/widgets/records_table.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Equipment & overheads (React `ModuleDataPage` for `equipment`, UX 4.7):
/// separate views per kind with their own empty states, metrics, and a
/// searchable, filterable list. A failed secondary read (counts, overhead
/// total, project names) shows an inline notice with its own retry.
class EquipmentListView extends StatelessWidget {
  const EquipmentListView({
    required this.view,
    required this.records,
    required this.counts,
    required this.search,
    required this.statusFilter,
    required this.onViewChanged,
    required this.onSearchChanged,
    required this.onStatusFilterChanged,
    required this.onPageChanged,
    required this.onOpenRecord,
    required this.onRetry,
    required this.onRetryCounts,
    this.overheadTotal,
    this.onRetryOverheadTotal,
    this.projectNames = const AsyncData({}),
    this.onRetryProjectNames,
    this.onAdd,
    super.key,
  });

  final EquipmentView view;
  final AsyncValue<Paged<AssetExpense>> records;

  /// Active counts per kind; metrics show "—" while it loads or fails.
  final AsyncValue<EquipmentCounts> counts;
  final VoidCallback onRetryCounts;

  /// Month-to-date overheads from the server's dashboard totals. Null when
  /// the role cannot read them (`/reports/dashboard` is Owner/Admin only);
  /// the metric then falls back to the active overhead record count.
  final AsyncValue<OverheadPeriodTotal>? overheadTotal;
  final VoidCallback? onRetryOverheadTotal;

  /// Project names for the Allocation column; ids without a name show
  /// "Project".
  final AsyncValue<Map<String, String>> projectNames;
  final VoidCallback? onRetryProjectNames;
  final String search;
  final ExpenseStatusFilter statusFilter;
  final ValueChanged<EquipmentView> onViewChanged;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<ExpenseStatusFilter> onStatusFilterChanged;
  final ValueChanged<int> onPageChanged;
  final ValueChanged<AssetExpense> onOpenRecord;
  final VoidCallback onRetry;

  /// Null when the role cannot add records.
  final VoidCallback? onAdd;

  String get _addLabel => switch (view) {
    EquipmentView.equipment => 'Add equipment',
    EquipmentView.overheads => 'Record overhead',
    EquipmentView.siteExpenses => 'Record site expense',
  };

  @override
  Widget build(BuildContext context) {
    final counts = this.counts.value;
    final overheadTotal = this.overheadTotal;
    final retryTotal = onRetryOverheadTotal;
    final retryNames = onRetryProjectNames;
    final add = ModuleAction(
      label: _addLabel,
      icon: LucideIcons.plus,
      emphasis: ModuleActionEmphasis.primary,
      onPressed: onAdd,
      disabledReason: onAdd == null
          ? 'Only an Owner or Administrator can add records'
          : null,
    );
    return ModuleListScaffold<AssetExpense>(
      eyebrow: 'Operations',
      title: 'Equipment & overheads',
      subtitle: view.subtitle,
      primaryAction: add,
      views: ModuleOptionSet<EquipmentView>(
        options: [
          for (final v in EquipmentView.values)
            ModuleOption(value: v, label: v.label, count: counts?.of(v.kind)),
        ],
        selected: view,
        onChanged: onViewChanged,
      ),
      metrics: [
        MetricData(
          label: 'Equipment items',
          value: counts?.equipment.toString() ?? '—',
          note: _countNote('Active register entries'),
          icon: LucideIcons.wrench,
        ),
        if (overheadTotal == null)
          MetricData(
            label: 'Overhead records',
            value: counts?.overheads.toString() ?? '—',
            note: _countNote('Active, all dates'),
            icon: LucideIcons.receipt,
          )
        else
          _overheadMetric(overheadTotal),
        MetricData(
          label: 'Site expenses',
          value: counts?.siteExpenses.toString() ?? '—',
          note: _countNote('Active, allocated to projects'),
          icon: LucideIcons.hardHat,
        ),
      ],
      notices: [
        if (this.counts.hasError)
          LoadNotice(
            subject: 'Record counts',
            error: this.counts.error,
            retryLabel: 'Reload counts',
            onRetry: onRetryCounts,
          ),
        if (overheadTotal != null && overheadTotal.hasError)
          LoadNotice(
            subject: 'Month-to-date overheads',
            error: overheadTotal.error,
            retryLabel: 'Reload overheads',
            onRetry: retryTotal ?? onRetry,
          ),
        if (view != EquipmentView.equipment && projectNames.hasError)
          LoadNotice(
            subject: 'Project names',
            error: projectNames.error,
            retryLabel: 'Reload project names',
            onRetry: retryNames ?? onRetry,
          ),
        const Callout(
          message:
              'Saving posts a cashbook outflow, or a vendor payable when the '
              'amount is owed. A record allocated to a project also debits '
              'that project. Corrections and voids post reversals.',
        ),
      ],
      recordsTitle: view.label,
      records: records,
      onRetry: onRetry,
      rowKey: (r) => r.id,
      rowActionLabel: 'View record',
      onRowAction: onOpenRecord,
      columns: _columns(view, projectNames.value ?? const {}),
      query: ModuleRecordsQuery(
        search: search,
        searchHint: 'Search item or vendor',
        onSearchChanged: onSearchChanged,
        filters: ModuleOptionSet<ExpenseStatusFilter>(
          options: [
            for (final f in ExpenseStatusFilter.values)
              ModuleOption(value: f, label: f.label),
          ],
          selected: statusFilter,
          onChanged: onStatusFilterChanged,
        ),
        isFiltered:
            search.isNotEmpty || statusFilter != ExpenseStatusFilter.all,
        onClearFilters: () {
          onSearchChanged('');
          onStatusFilterChanged(ExpenseStatusFilter.all);
        },
        onPageChanged: onPageChanged,
      ),
      emptyCopy: ModuleEmptyCopy(
        emptyTitle: switch (view) {
          EquipmentView.equipment => 'No equipment yet',
          EquipmentView.overheads => 'No overheads yet',
          EquipmentView.siteExpenses => 'No site expenses yet',
        },
        emptyMessage: switch (view) {
          EquipmentView.equipment =>
            'Add durable equipment such as mixers, scaffolding or tools.',
          EquipmentView.overheads =>
            'Record business running costs such as rent or electricity.',
          EquipmentView.siteExpenses =>
            'Record costs incurred on a project site.',
        },
        emptyAction: onAdd == null ? null : add,
        noMatchMessage: 'No records match this search or status.',
      ),
    );
  }

  /// The count metric's note, or why its value is missing.
  String _countNote(String note) => switch (counts) {
    AsyncValue(hasValue: true) => note,
    AsyncError() => 'Not loaded',
    _ => note,
  };

  /// Server-computed overheads for the month to date, covering loading,
  /// error and data.
  static MetricData _overheadMetric(AsyncValue<OverheadPeriodTotal> total) {
    final (value, note) = switch (total) {
      AsyncValue(value: final t?) => (
        formatMoneyCompact(t.amount),
        'Month-to-date, ${formatDate(t.from)} – ${formatDate(t.to)}',
      ),
      AsyncError() => ('—', 'Month-to-date · not loaded'),
      _ => ('—', 'Month-to-date'),
    };
    return MetricData(
      label: 'Month-to-date overheads',
      value: value,
      note: note,
      icon: LucideIcons.receipt,
    );
  }

  static List<RecordColumn<AssetExpense>> _columns(
    EquipmentView view,
    Map<String, String> projectNames,
  ) {
    final equipment = view == EquipmentView.equipment;
    return [
      RecordColumn(
        label: equipment ? 'Equipment' : 'Description',
        width: 220,
        cell: (_, r) =>
            Text(r.name, maxLines: 2, overflow: TextOverflow.ellipsis),
      ),
      RecordColumn(
        label: equipment ? 'Type' : 'Category',
        width: 140,
        cell: (_, r) => Text(r.category),
      ),
      RecordColumn(
        label: equipment ? 'Purchase date' : 'Date',
        width: 130,
        cell: (_, r) => Text(formatDate(r.entryDate)),
      ),
      RecordColumn(
        label: 'Vendor',
        width: 160,
        cell: (_, r) => Text(r.vendorName ?? '—'),
      ),
      if (!equipment)
        RecordColumn(
          label: 'Allocation',
          width: 170,
          cell: (_, r) => Text(_allocation(r, projectNames)),
        ),
      RecordColumn(
        label: 'Amount',
        width: 130,
        numeric: true,
        cell: (_, r) =>
            Text(formatMoney(r.amount), style: AppTypography.amount),
      ),
      if (equipment)
        RecordColumn(
          label: 'Condition',
          width: 130,
          cell: (_, r) => Text(r.condition ?? '—'),
        ),
      RecordColumn(
        label: 'Status',
        width: 110,
        cell: (_, r) => StatusBadge(label: r.status.label, tone: r.status.tone),
      ),
    ];
  }

  static String _allocation(AssetExpense r, Map<String, String> names) {
    final projectId = r.projectId;
    if (projectId != null) return names[projectId] ?? 'Project';
    if (r.vehicleId != null) return 'Vehicle';
    return r.kind == AssetExpenseKind.siteExpense ? 'Project' : 'Not allocated';
  }
}
