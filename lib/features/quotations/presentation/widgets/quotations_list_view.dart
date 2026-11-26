import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_project.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_summary.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_labels.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_list_filter.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_list_metrics.dart';
import 'package:heavens_architecture/features/quotations/presentation/widgets/quotation_project_picker.dart';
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

/// Money → Quotations & variations (React `ModulePage` with
/// `moduleKey="quotations"`): project picker, metrics, the money-meaning
/// callout and the project's quotation versions.
class QuotationsListView extends StatelessWidget {
  const QuotationsListView({
    required this.projects,
    required this.selectedProjectId,
    required this.records,
    required this.filter,
    required this.search,
    required this.onProjectSelected,
    required this.onFilterChanged,
    required this.onSearchChanged,
    required this.onClearFilters,
    required this.onOpen,
    this.metrics,
    this.onCreate,
    this.createBlockedReason,
    this.onRetry,
    this.onRetryProjects,
    this.returnContext,
    this.onReturn,
    super.key,
  });

  static const title = 'Quotations & variations';

  final AsyncValue<Paged<QuotationProject>> projects;
  final String? selectedProjectId;

  /// The selected project's rows after filter and search.
  final AsyncValue<Paged<QuotationSummary>> records;
  final QuotationListMetrics? metrics;
  final QuotationListFilter filter;
  final String search;
  final ValueChanged<String> onProjectSelected;
  final ValueChanged<QuotationListFilter> onFilterChanged;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearFilters;
  final ValueChanged<QuotationSummary> onOpen;

  /// Null hides "Create quotation" (role without write access).
  final VoidCallback? onCreate;

  /// Shows "Create quotation" disabled with this reason, such as a closed
  /// project.
  final String? createBlockedReason;
  final VoidCallback? onRetry;
  final VoidCallback? onRetryProjects;

  /// Set when another screen handed off here, such as a project workspace.
  final ReturnContext? returnContext;
  final VoidCallback? onReturn;

  @override
  Widget build(BuildContext context) {
    final hasProject = selectedProjectId != null;
    final onCreate = this.onCreate;
    final blocked = hasProject
        ? createBlockedReason
        : 'Choose a project first.';
    final create = onCreate == null
        ? null
        : ModuleAction(
            label: 'Create quotation',
            icon: LucideIcons.plus,
            emphasis: ModuleActionEmphasis.primary,
            onPressed: blocked == null ? onCreate : null,
            disabledReason: blocked,
          );
    final metrics = this.metrics;
    final back = returnContext;
    final onReturn = this.onReturn;
    return ModuleListScaffold<QuotationSummary>(
      eyebrow: 'Money',
      title: title,
      subtitle:
          'One source record shared by project workspaces and the review '
          'queue.',
      primaryAction: create,
      metrics: metrics == null ? const [] : _metricData(metrics),
      notices: [
        if (back != null && onReturn != null)
          ReturnLink(returnContext: back, onPressed: onReturn),
        const Callout(
          message:
              'Only an approved quotation or variation changes project '
              'credit. Approval does not create a cashbook receipt.',
        ),
      ],
      extras: QuotationProjectPicker(
        projects: projects,
        selectedProjectId: selectedProjectId,
        onSelected: onProjectSelected,
        onRetry: onRetryProjects,
      ),
      recordsTitle: 'Project quotations',
      records: records,
      columns: _columns,
      rowKey: (row) => row.id,
      rowActionLabel: 'Review details',
      onRowAction: onOpen,
      mediumLayout: RecordsMediumLayout.table,
      onRetry: onRetry,
      query: ModuleRecordsQuery(
        search: search,
        searchHint: 'Search quotation number or title',
        onSearchChanged: onSearchChanged,
        filters: ModuleOptionSet<QuotationListFilter>(
          options: [
            for (final f in QuotationListFilter.values)
              ModuleOption(value: f, label: f.label),
          ],
          selected: filter,
          onChanged: onFilterChanged,
        ),
        isFiltered:
            hasProject &&
            (filter != QuotationListFilter.all || search.trim().isNotEmpty),
        onClearFilters: onClearFilters,
      ),
      emptyCopy: hasProject
          ? ModuleEmptyCopy(
              emptyTitle: 'No quotations yet',
              emptyMessage:
                  'Quotations and variations for this project appear here.',
              emptyAction: create,
              noMatchTitle: 'No matching quotations',
              noMatchMessage:
                  'No quotations match this view. Try changing the filter.',
            )
          : const ModuleEmptyCopy(
              emptyTitle: 'Choose a project',
              emptyMessage:
                  'Pick a project above to see and review its quotations.',
            ),
    );
  }

  static List<MetricData> _metricData(QuotationListMetrics metrics) => [
    MetricData(
      label: 'Awaiting review',
      value: '${metrics.awaitingReview}',
      note: 'Submitted revisions',
      icon: LucideIcons.clipboardCheck,
      tone: MetricTone.warning,
    ),
    MetricData(
      label: 'Approved in force',
      value: formatMoneyCompact(metrics.approvedTotal),
      note: 'Project credit, not receipts',
      icon: LucideIcons.circleCheck,
    ),
    MetricData(
      label: 'Draft quotations',
      value: '${metrics.drafts}',
      note: 'No ledger effect',
      icon: LucideIcons.fileText,
    ),
  ];

  static final List<RecordColumn<QuotationSummary>> _columns = [
    RecordColumn(
      label: 'Quotation',
      width: 260,
      cell: (context, row) => Text(
        '${row.quotationNumber} · ${row.title}',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    ),
    RecordColumn(
      label: 'Type',
      width: 140,
      cell: (context, row) => Text(row.kind.label),
    ),
    RecordColumn(
      label: 'Revision',
      width: 90,
      cell: (context, row) => Text('v${row.version}'),
    ),
    RecordColumn(
      label: 'Date',
      width: 120,
      cell: (context, row) => Text(formatDate(row.quotationDate)),
    ),
    RecordColumn(
      label: 'Grand total',
      width: 140,
      numeric: true,
      cell: (context, row) => Text(
        formatMoney(row.grandTotal, omitZeroPaise: true),
        style: AppTypography.amount,
      ),
    ),
    RecordColumn(
      label: 'Status',
      width: 130,
      cell: (context, row) =>
          StatusBadge(label: row.status.label, tone: row.status.tone),
    ),
  ];
}
