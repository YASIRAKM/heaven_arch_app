import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_labels.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_filter.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_view_data.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/module_list_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';
import 'package:heavens_architecture/shared/widgets/module/module_records_card.dart';
import 'package:heavens_architecture/shared/widgets/records_table.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

/// The settlement module's entry list (React `ModuleDataPage` for
/// `settlement`). The API has no business-wide settlement list; settlements
/// are project-scoped, so the list is of projects, each opening its
/// reconciliation.
class SettlementProjectsView extends StatelessWidget {
  const SettlementProjectsView({
    required this.projects,
    required this.filter,
    required this.onFilterChanged,
    required this.search,
    required this.onSearchChanged,
    required this.onOpenProject,
    this.onClearFilters,
    this.onPageChanged,
    this.onRetry,
    super.key,
  });

  /// One page of projects from the server.
  final AsyncValue<Paged<SettlementProjectViewData>> projects;
  final SettlementProjectFilter filter;
  final ValueChanged<SettlementProjectFilter> onFilterChanged;
  final String search;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<SettlementProjectViewData> onOpenProject;
  final VoidCallback? onClearFilters;
  final ValueChanged<int>? onPageChanged;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return ModuleListScaffold<SettlementProjectViewData>(
      eyebrow: 'Money',
      title: 'Settlement & closeout',
      subtitle:
          'Project-scoped, source-based reconciliation with explicit '
          'exceptions.',
      notices: const [
        Callout(
          message:
              'Settlements reconcile approved and posted source records only. '
              'Open a project to preview its reconciliation and save a draft. '
              'Finalizing closes the project to new postings until an Owner '
              'reopens it.',
        ),
      ],
      recordsTitle: 'Projects',
      records: projects,
      rowKey: (project) => project.id,
      rowActionLabel: 'Open reconciliation',
      onRowAction: onOpenProject,
      onRetry: onRetry,
      columns: [
        RecordColumn(
          label: 'Project',
          width: 240,
          cell: (_, project) =>
              Text(project.name, maxLines: 2, overflow: TextOverflow.ellipsis),
        ),
        RecordColumn(
          label: 'Client',
          width: 200,
          cell: (_, project) => Text(
            project.clientName,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        RecordColumn(
          label: 'Place',
          width: 150,
          cell: (_, project) => Text(project.place ?? '—'),
        ),
        RecordColumn(
          label: 'Project status',
          width: 140,
          cell: (_, project) => StatusBadge(
            label: project.status.label,
            tone: project.status.tone,
          ),
        ),
      ],
      query: ModuleRecordsQuery(
        search: search,
        searchHint: 'Search project, client or place',
        onSearchChanged: onSearchChanged,
        filters: ModuleOptionSet<SettlementProjectFilter>(
          options: [
            for (final value in SettlementProjectFilter.values)
              ModuleOption(value: value, label: value.label),
          ],
          selected: filter,
          onChanged: onFilterChanged,
        ),
        isFiltered:
            search.trim().isNotEmpty || filter != SettlementProjectFilter.all,
        onClearFilters:
            onClearFilters ??
            () {
              onSearchChanged('');
              onFilterChanged(SettlementProjectFilter.all);
            },
        onPageChanged: onPageChanged,
      ),
      emptyCopy: const ModuleEmptyCopy(
        emptyTitle: 'No projects yet',
        emptyMessage:
            'Settlements start from a project. Create a project under '
            'Projects first.',
        noMatchTitle: 'No matching projects',
        noMatchMessage: 'No projects match this search or status.',
      ),
    );
  }
}
