import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/bills/presentation/bills_labels.dart';
import 'package:heavens_architecture/features/bills/presentation/models/bills_metrics.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_status.dart';
import 'package:heavens_architecture/shared/bills/bill_flow_panel.dart';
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

/// Money → Bills review (React `modules.bills`, UX §4.9): the queue of
/// material bills with their gross, net and status. A View: data and
/// callbacks only.
class BillsListView extends StatelessWidget {
  const BillsListView({
    required this.bills,
    required this.metrics,
    required this.status,
    required this.search,
    required this.onStatusChanged,
    required this.onSearchChanged,
    required this.onPageChanged,
    required this.onClearFilters,
    required this.onOpenBill,
    required this.onOpenMaterials,
    required this.onRetry,
    this.onReviewNext,
    super.key,
  });

  final AsyncValue<Paged<MaterialBill>> bills;
  final AsyncValue<BillsMetrics> metrics;
  final MaterialBillStatus? status;
  final String search;
  final ValueChanged<MaterialBillStatus?> onStatusChanged;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<int> onPageChanged;
  final VoidCallback onClearFilters;
  final ValueChanged<MaterialBill> onOpenBill;

  /// Bills are captured in Operations → Materials (UX §4.9 empty queue).
  final VoidCallback onOpenMaterials;
  final VoidCallback onRetry;

  /// Opens the next draft; null when no draft is waiting.
  final VoidCallback? onReviewNext;

  List<MetricData> get _metrics {
    final data = metrics.value;
    String count(int? value) => value == null ? '—' : '$value';
    return [
      MetricData(
        label: 'Waiting for review',
        value: count(data?.drafts),
        note: 'Draft bills',
        icon: LucideIcons.clipboardCheck,
        tone: MetricTone.warning,
      ),
      MetricData(
        label: 'Reviewed, not posted',
        value: count(data?.reviewed),
        note: 'No ledger effect yet',
        icon: LucideIcons.fileCheck,
      ),
      MetricData(
        label: 'Posted this month',
        value: count(data?.postedThisMonth),
        note: 'By bill date',
        icon: LucideIcons.receipt,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final reviewNext = ModuleAction(
      label: 'Review next bill',
      icon: LucideIcons.arrowRight,
      emphasis: ModuleActionEmphasis.primary,
      onPressed: onReviewNext,
      disabledReason: onReviewNext == null
          ? 'No draft bills are waiting for review'
          : null,
    );
    final captureInMaterials = ModuleAction(
      label: 'Go to Materials & bills',
      icon: LucideIcons.package,
      onPressed: onOpenMaterials,
    );
    return ModuleListScaffold<MaterialBill>(
      eyebrow: 'Money',
      title: 'Bills review',
      subtitle:
          'Verify source, lines, returns and net amount before a bill is '
          'posted.',
      primaryAction: reviewNext,
      metrics: _metrics,
      notices: const [
        Callout(
          message:
              'A posted net bill debits project credit and increases vendor '
              'payable. It is not a cash payment.',
        ),
      ],
      extras: const BillFlowPanel.review(),
      recordsTitle: 'Bill queue',
      records: bills,
      columns: _columns,
      rowKey: (bill) => bill.id,
      rowActionLabel: 'Open bill',
      onRowAction: onOpenBill,
      onRetry: onRetry,
      query: ModuleRecordsQuery(
        search: search,
        searchHint: 'Search vendor, bill number or category',
        onSearchChanged: onSearchChanged,
        filters: ModuleOptionSet<MaterialBillStatus?>(
          options: const [
            ModuleOption(value: null, label: 'All bills'),
            ModuleOption(value: MaterialBillStatus.draft, label: 'Draft'),
            ModuleOption(value: MaterialBillStatus.reviewed, label: 'Reviewed'),
            ModuleOption(value: MaterialBillStatus.posted, label: 'Posted'),
            ModuleOption(value: MaterialBillStatus.voided, label: 'Voided'),
          ],
          selected: status,
          onChanged: onStatusChanged,
        ),
        isFiltered: search.isNotEmpty || status != null,
        onClearFilters: onClearFilters,
        onPageChanged: onPageChanged,
      ),
      emptyCopy: ModuleEmptyCopy(
        emptyTitle: 'No bills yet',
        emptyMessage:
            'Bills are captured in Operations → Materials & bills, then '
            'reviewed here.',
        emptyAction: captureInMaterials,
        noMatchMessage: 'No bills match this view. Try changing the filter.',
      ),
    );
  }

  static final _columns = <RecordColumn<MaterialBill>>[
    RecordColumn(
      label: 'Bill',
      width: 130,
      cell: (_, b) => Text(b.billNumber, maxLines: 2),
    ),
    RecordColumn(
      label: 'Vendor',
      width: 190,
      cell: (_, b) => Text(b.vendorName, maxLines: 2),
    ),
    RecordColumn(
      label: 'Project',
      width: 190,
      cell: (_, b) => Text(b.projectName ?? 'No project', maxLines: 2),
    ),
    RecordColumn(
      label: 'Date',
      width: 120,
      cell: (_, b) => Text(formatDate(b.billDate)),
    ),
    RecordColumn(
      label: 'Gross',
      width: 130,
      numeric: true,
      cell: (_, b) =>
          Text(formatMoney(b.grossAmount), style: AppTypography.amount),
    ),
    RecordColumn(
      label: 'Net amount',
      width: 130,
      numeric: true,
      cell: (_, b) =>
          Text(formatMoney(b.netAmount), style: AppTypography.amount),
    ),
    RecordColumn(
      label: 'Status',
      width: 120,
      cell: (_, b) => StatusBadge(label: b.status.label, tone: b.status.tone),
    ),
  ];
}
