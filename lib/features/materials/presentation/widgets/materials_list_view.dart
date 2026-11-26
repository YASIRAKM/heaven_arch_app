import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_state.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_status.dart';
import 'package:heavens_architecture/features/materials/presentation/materials_labels.dart';
import 'package:heavens_architecture/features/materials/presentation/materials_query_keys.dart';
import 'package:heavens_architecture/features/materials/presentation/models/materials_metrics.dart';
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

/// Operations → Materials & bills (React `modules.materials`, UX §4.5):
/// the bills captured in the field, and the capture review queue.
class MaterialsListView extends StatelessWidget {
  const MaterialsListView({
    required this.view,
    required this.bills,
    required this.captures,
    required this.metrics,
    required this.billStatus,
    required this.captureState,
    required this.search,
    required this.onBillStatusChanged,
    required this.onCaptureStateChanged,
    required this.onSearchChanged,
    required this.onPageChanged,
    required this.onClearFilters,
    required this.onOpenBill,
    required this.onOpenCapture,
    required this.onRetry,
    this.onViewChanged,
    this.onCapture,
    super.key,
  });

  final MaterialsView view;
  final AsyncValue<Paged<MaterialBill>> bills;
  final AsyncValue<Paged<Capture>> captures;
  final AsyncValue<MaterialsMetrics> metrics;
  final MaterialBillStatus? billStatus;
  final CaptureState? captureState;
  final String search;

  /// Null when the role cannot read captures; the view switcher is hidden.
  final ValueChanged<MaterialsView>? onViewChanged;
  final ValueChanged<MaterialBillStatus?> onBillStatusChanged;
  final ValueChanged<CaptureState?> onCaptureStateChanged;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<int> onPageChanged;
  final VoidCallback onClearFilters;
  final ValueChanged<MaterialBill> onOpenBill;
  final ValueChanged<Capture> onOpenCapture;

  /// Null when the role cannot capture bills.
  final VoidCallback? onCapture;
  final VoidCallback onRetry;

  static const _title = 'Materials & bills';
  static const _subtitle =
      'Capture source documents, verify every line, then hand off for review.';

  ModuleAction get _captureAction => ModuleAction(
    label: 'Capture bill',
    icon: LucideIcons.plus,
    emphasis: ModuleActionEmphasis.primary,
    onPressed: onCapture,
    disabledReason: onCapture == null ? 'Your role cannot capture bills' : null,
  );

  ModuleOptionSet<MaterialsView>? get _views {
    final onViewChanged = this.onViewChanged;
    if (onViewChanged == null) return null;
    return ModuleOptionSet<MaterialsView>(
      options: const [
        ModuleOption(value: MaterialsView.bills, label: 'Bills'),
        ModuleOption(value: MaterialsView.captures, label: 'Captures'),
      ],
      selected: view,
      onChanged: onViewChanged,
    );
  }

  List<MetricData> get _metrics {
    final data = metrics.value;
    String count(int? value) => value == null ? '—' : '$value';
    return [
      MetricData(
        label: 'Bills this month',
        value: count(data?.billsThisMonth),
        note: 'By bill date',
        icon: LucideIcons.package,
      ),
      MetricData(
        label: 'Drafts',
        value: count(data?.drafts),
        note: 'Drafts do not affect ledgers',
        icon: LucideIcons.clipboardCheck,
        tone: MetricTone.warning,
      ),
      if (onViewChanged != null)
        MetricData(
          label: 'Captures to review',
          value: count(data?.capturesToReview),
          note: 'OCR and voice drafts',
          icon: LucideIcons.scanLine,
          tone: MetricTone.warning,
        ),
    ];
  }

  static const _notice = Callout(
    message:
        'A posted bill debits project credit and increases vendor payable. '
        'It is not a cash payment.',
  );

  @override
  Widget build(BuildContext context) => switch (view) {
    MaterialsView.bills => ModuleListScaffold<MaterialBill>(
      eyebrow: 'Operations',
      title: _title,
      subtitle: _subtitle,
      primaryAction: _captureAction,
      views: _views,
      metrics: _metrics,
      notices: const [_notice],
      extras: const BillFlowPanel(),
      recordsTitle: 'Recent bills',
      records: bills,
      columns: _billColumns,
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
            ModuleOption(value: MaterialBillStatus.reviewed, label: 'Review'),
            ModuleOption(value: MaterialBillStatus.posted, label: 'Posted'),
          ],
          selected: billStatus,
          onChanged: onBillStatusChanged,
        ),
        isFiltered: search.isNotEmpty || billStatus != null,
        onClearFilters: onClearFilters,
        onPageChanged: onPageChanged,
      ),
      emptyCopy: ModuleEmptyCopy(
        emptyTitle: 'No bills yet',
        emptyMessage: 'Capture a bill to start the review flow.',
        emptyAction: _captureAction,
        noMatchMessage: 'No bills match this view. Try changing the filter.',
      ),
    ),
    MaterialsView.captures => ModuleListScaffold<Capture>(
      eyebrow: 'Operations',
      title: _title,
      subtitle: _subtitle,
      primaryAction: _captureAction,
      views: _views,
      metrics: _metrics,
      notices: const [
        Callout(
          message:
              'OCR and transcripts only suggest a draft. A person reviews '
              'every value before anything is posted.',
        ),
      ],
      recordsTitle: 'Captures',
      records: captures,
      columns: _captureColumns,
      rowKey: (capture) => capture.id,
      rowActionLabel: 'Review',
      onRowAction: onOpenCapture,
      onRetry: onRetry,
      query: ModuleRecordsQuery(
        filters: ModuleOptionSet<CaptureState?>(
          options: const [
            ModuleOption(value: null, label: 'All captures'),
            ModuleOption(
              value: CaptureState.needsReview,
              label: 'Needs review',
            ),
            ModuleOption(value: CaptureState.confirmed, label: 'Confirmed'),
            ModuleOption(value: CaptureState.rejected, label: 'Rejected'),
            ModuleOption(value: CaptureState.failed, label: 'Failed'),
          ],
          selected: captureState,
          onChanged: onCaptureStateChanged,
        ),
        isFiltered: captureState != null,
        onClearFilters: onClearFilters,
        onPageChanged: onPageChanged,
      ),
      emptyCopy: ModuleEmptyCopy(
        emptyTitle: 'No captures yet',
        emptyMessage: 'Voice and document captures appear here for review.',
        emptyAction: _captureAction,
      ),
    ),
  };

  static final _billColumns = <RecordColumn<MaterialBill>>[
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
      label: 'Net amount',
      width: 130,
      numeric: true,
      cell: (_, b) =>
          Text(formatMoney(b.netAmount), style: AppTypography.amount),
    ),
    RecordColumn(
      label: 'Source',
      width: 120,
      cell: (_, b) => Text(b.captureMode.label),
    ),
    RecordColumn(
      label: 'Status',
      width: 120,
      cell: (_, b) => StatusBadge(label: b.status.label, tone: b.status.tone),
    ),
  ];

  static final _captureColumns = <RecordColumn<Capture>>[
    RecordColumn(
      label: 'Captured',
      width: 170,
      cell: (_, c) => Text(formatDateTime(c.createdAtUtc)),
    ),
    RecordColumn(
      label: 'Source',
      width: 120,
      cell: (_, c) => Text(c.mode.label),
    ),
    RecordColumn(
      label: 'Creates',
      width: 130,
      cell: (_, c) => Text(c.target.label),
    ),
    RecordColumn(
      label: 'Bill no.',
      width: 140,
      cell: (_, c) => Text(c.reviewed?.billNumber ?? '—', maxLines: 2),
    ),
    RecordColumn(
      label: 'Reviewed net',
      width: 140,
      numeric: true,
      cell: (_, c) => Text(
        switch (c.reviewedNetAmount) {
          null => '—',
          final net => formatMoney(net),
        },
        style: AppTypography.amount,
      ),
    ),
    RecordColumn(
      label: 'State',
      width: 140,
      cell: (_, c) => StatusBadge(label: c.state.label, tone: c.state.tone),
    ),
  ];
}
