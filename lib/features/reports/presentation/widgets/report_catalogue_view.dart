import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_family.dart';
import 'package:heavens_architecture/features/reports/presentation/models/reports_copy.dart';
import 'package:heavens_architecture/features/reports/presentation/models/reports_route_state.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_list_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';
import 'package:heavens_architecture/shared/widgets/module/module_records_card.dart';
import 'package:heavens_architecture/shared/widgets/records_table.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The report catalogue (React `reports` module page): one row per report
/// family the role can open, grouped by Projects, Operations and Money.
///
/// A View: data and callbacks only. The list is static, so it is always in
/// the data state; an empty list means the role or the filter hides every
/// family.
class ReportCatalogueView extends StatelessWidget {
  const ReportCatalogueView({
    required this.families,
    required this.availableCount,
    required this.views,
    required this.group,
    required this.search,
    required this.isFiltered,
    required this.onSearchChanged,
    required this.onGroupChanged,
    required this.onClearFilters,
    required this.onOpenPreview,
    required this.onRunPreview,
    super.key,
  });

  /// The families to list, already narrowed by role, group and search.
  final List<ReportFamily> families;

  /// How many families the role can open, before any filter.
  final int availableCount;
  final ModuleOptionSet<ReportsView> views;
  final ReportGroup? group;
  final String search;
  final bool isFiltered;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<ReportGroup?> onGroupChanged;
  final VoidCallback onClearFilters;
  final ValueChanged<ReportFamily> onOpenPreview;
  final VoidCallback onRunPreview;

  @override
  Widget build(BuildContext context) {
    return ModuleListScaffold<ReportFamily>(
      eyebrow: ReportsCopy.eyebrow,
      title: ReportsCopy.title,
      subtitle: ReportsCopy.subtitle,
      icon: LucideIcons.chartNoAxesCombined,
      primaryAction: ModuleAction(
        label: 'Run preview',
        icon: LucideIcons.play,
        emphasis: ModuleActionEmphasis.primary,
        onPressed: onRunPreview,
      ),
      views: views,
      metrics: [
        MetricData(
          label: 'Report families',
          value: '$availableCount',
          note: 'Available to your role',
          icon: LucideIcons.files,
        ),
        const MetricData(
          label: 'Default period',
          value: 'Current month',
          note: 'Used when no dates are chosen',
          icon: LucideIcons.calendar,
        ),
        const MetricData(
          label: 'Export retention',
          value: '24 hours',
          note: 'Download links expire after 30 minutes',
          icon: LucideIcons.clock,
        ),
      ],
      notices: const [Callout(message: ReportsCopy.readOnlyCallout)],
      recordsTitle: 'Report catalogue',
      records: AsyncData(
        Paged<ReportFamily>(
          items: families,
          page: 1,
          pageSize: families.isEmpty ? 1 : families.length,
          totalCount: families.length,
          totalPages: 1,
        ),
      ),
      columns: [
        RecordColumn(
          label: 'Report',
          width: 220,
          cell: (_, family) => Text(family.label),
        ),
        RecordColumn(
          label: 'What it covers',
          width: 300,
          cell: (_, family) => Text(family.scope),
        ),
        RecordColumn(
          label: 'Available filters',
          width: 200,
          cell: (_, family) => Text(family.filtersText),
        ),
        RecordColumn(
          label: 'Formats',
          width: 150,
          cell: (_, family) => const Text('PDF · XLSX · CSV'),
        ),
      ],
      rowKey: (family) => family.name,
      rowActionLabel: 'Open preview',
      onRowAction: onOpenPreview,
      query: ModuleRecordsQuery(
        search: search,
        searchHint: 'Search reports',
        onSearchChanged: onSearchChanged,
        filters: ModuleOptionSet<ReportGroup?>(
          options: [
            const ModuleOption(value: null, label: 'All reports'),
            for (final g in ReportGroup.values)
              ModuleOption(value: g, label: g.label),
          ],
          selected: group,
          onChanged: onGroupChanged,
        ),
        isFiltered: isFiltered,
        onClearFilters: onClearFilters,
      ),
      emptyCopy: const ModuleEmptyCopy(
        emptyTitle: 'No reports available',
        emptyMessage: 'Your role cannot open any report family.',
        noMatchTitle: 'No matching reports',
        noMatchMessage:
            'No report matches this search or group. Try another filter.',
      ),
    );
  }
}
