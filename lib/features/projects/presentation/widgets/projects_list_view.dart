import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/shared/projects/project_labels.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_list_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';
import 'package:heavens_architecture/shared/widgets/module/module_records_card.dart';
import 'package:heavens_architecture/shared/widgets/records_table.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Status counts for the Projects metrics, already loaded by the page.
/// Null while loading or when the counts could not be read.
@immutable
final class ProjectCountsViewData {
  const ProjectCountsViewData({
    required this.active,
    required this.planned,
    required this.onHold,
  });

  final int active;
  final int planned;
  final int onHold;
}

/// The Projects list (React `ModulePage` with `modules.projects`): header,
/// status metrics, status filter chips, server search and a paged table of
/// client-owned projects. Also used as the workspace project picker with
/// [pickerMode].
class ProjectsListView extends StatelessWidget {
  const ProjectsListView({
    required this.records,
    required this.search,
    required this.status,
    required this.onSearchChanged,
    required this.onStatusChanged,
    required this.onPageChanged,
    required this.onOpen,
    required this.onRetry,
    required this.onClearFilters,
    this.counts,
    this.onAdd,
    this.addDisabledReason,
    this.clientFilterName,
    this.onClearClientFilter,
    this.pickerMode = false,
    super.key,
  });

  final AsyncValue<Paged<Project>> records;
  final ProjectCountsViewData? counts;
  final String search;

  /// Null shows every status.
  final ProjectStatus? status;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<ProjectStatus?> onStatusChanged;
  final ValueChanged<int> onPageChanged;
  final ValueChanged<Project> onOpen;
  final VoidCallback onRetry;

  /// Clears search, status and the client filter in one step.
  final VoidCallback onClearFilters;

  /// Null when the role cannot add projects.
  final VoidCallback? onAdd;
  final String? addDisabledReason;

  /// Set when the list is narrowed to one client (from a client profile).
  final String? clientFilterName;
  final VoidCallback? onClearClientFilter;

  /// The `/projects/workspace` landing: choose a project to open.
  final bool pickerMode;

  static const _filters = <ModuleOption<ProjectStatus?>>[
    ModuleOption(value: null, label: 'All projects'),
    ModuleOption(value: ProjectStatus.planned, label: 'Planned'),
    ModuleOption(value: ProjectStatus.active, label: 'Active'),
    ModuleOption(value: ProjectStatus.onHold, label: 'On hold'),
    ModuleOption(value: ProjectStatus.closed, label: 'Closed'),
  ];

  @override
  Widget build(BuildContext context) {
    final add = ModuleAction(
      label: 'Add project',
      icon: LucideIcons.plus,
      emphasis: ModuleActionEmphasis.primary,
      onPressed: onAdd,
      disabledReason: onAdd == null ? addDisabledReason : null,
    );
    final clientName = clientFilterName;
    final counts = this.counts;
    return ModuleListScaffold<Project>(
      eyebrow: 'Projects',
      title: pickerMode ? 'Project workspace' : 'Projects',
      subtitle: pickerMode
          ? 'Choose a project to open its workspace.'
          : 'Client-owned work, grouped by relationship with credit context '
                'visible.',
      primaryAction: pickerMode ? null : add,
      metrics: pickerMode
          ? const []
          : [
              MetricData(
                label: 'Active projects',
                value: counts == null ? '—' : '${counts.active}',
                note: 'In progress on site',
                icon: LucideIcons.folderKanban,
              ),
              MetricData(
                label: 'Planned',
                value: counts == null ? '—' : '${counts.planned}',
                note: 'Not started yet',
                icon: LucideIcons.calendarDays,
              ),
              MetricData(
                label: 'On hold',
                value: counts == null ? '—' : '${counts.onHold}',
                note: 'Paused projects',
                icon: LucideIcons.pause,
                tone: MetricTone.warning,
              ),
            ],
      notices: [
        if (clientName != null) ...[
          Callout(message: 'Showing projects owned by $clientName.'),
          if (onClearClientFilter != null)
            Align(
              alignment: Alignment.centerLeft,
              child: ActionChip(
                avatar: const Icon(LucideIcons.x, size: 14),
                label: const Text('Clear client filter'),
                onPressed: onClearClientFilter,
              ),
            ),
        ],
      ],
      recordsTitle: pickerMode ? 'Recent projects' : 'Project directory',
      records: records,
      onRetry: onRetry,
      columns: _columns,
      rowKey: (p) => p.id,
      rowActionLabel: 'Open workspace',
      onRowAction: onOpen,
      query: ModuleRecordsQuery(
        search: search,
        searchHint: 'Search project, client or site',
        onSearchChanged: onSearchChanged,
        filters: ModuleOptionSet<ProjectStatus?>(
          options: _filters,
          selected: status,
          onChanged: onStatusChanged,
        ),
        isFiltered:
            search.isNotEmpty || status != null || clientFilterName != null,
        onClearFilters: onClearFilters,
        onPageChanged: onPageChanged,
      ),
      emptyCopy: ModuleEmptyCopy(
        emptyTitle: 'No projects yet',
        emptyMessage: onAdd == null
            ? 'Projects you are assigned to appear here.'
            : 'Add a project under an active client to start tracking work.',
        emptyAction: onAdd == null || pickerMode ? null : add,
        noMatchTitle: 'No matching projects',
        noMatchMessage: 'No projects match this search or status.',
      ),
    );
  }

  static final _columns = <RecordColumn<Project>>[
    RecordColumn(
      label: 'Project',
      width: 240,
      cell: (_, p) =>
          Text(p.name, maxLines: 2, overflow: TextOverflow.ellipsis),
    ),
    RecordColumn(
      label: 'Category',
      width: 130,
      cell: (_, p) => Text(p.category.label),
    ),
    RecordColumn(
      label: 'Site',
      width: 200,
      cell: (_, p) => Text(
        p.place ?? p.siteAddress ?? '—',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    ),
    RecordColumn(
      label: 'Client',
      width: 200,
      cell: (_, p) =>
          Text(p.clientName, maxLines: 2, overflow: TextOverflow.ellipsis),
    ),
    RecordColumn(
      label: 'Area',
      width: 130,
      numeric: true,
      cell: (_, p) => Text(formatArea(p.totalSqft)),
    ),
    RecordColumn(
      label: 'Status',
      width: 120,
      cell: (_, p) => StatusBadge(label: p.status.label, tone: p.status.tone),
    ),
  ];
}
