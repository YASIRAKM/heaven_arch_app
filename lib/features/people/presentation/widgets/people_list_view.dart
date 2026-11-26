import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee.dart';
import 'package:heavens_architecture/features/people/presentation/models/employee_counts.dart';
import 'package:heavens_architecture/features/people/presentation/models/employee_display.dart';
import 'package:heavens_architecture/features/people/presentation/models/people_permissions.dart';
import 'package:heavens_architecture/features/people/presentation/models/people_route_query.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_list_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';
import 'package:heavens_architecture/shared/widgets/module/module_records_card.dart';
import 'package:heavens_architecture/shared/widgets/records_table.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The People & crew directory (React `modules.people`). Data and callbacks
/// only; `PeoplePage` binds it.
class PeopleListView extends StatelessWidget {
  const PeopleListView({
    required this.records,
    required this.counts,
    required this.query,
    required this.onSearchChanged,
    required this.onFilterChanged,
    required this.onPageChanged,
    required this.onOpen,
    required this.onRetry,
    this.onAdd,
    super.key,
  });

  final AsyncValue<Paged<Employee>> records;
  final AsyncValue<EmployeeCounts> counts;
  final PeopleRouteQuery query;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<PeopleFilter> onFilterChanged;
  final ValueChanged<int> onPageChanged;
  final ValueChanged<Employee> onOpen;
  final VoidCallback onRetry;

  /// Null when the role cannot add employees; the button then explains why.
  final VoidCallback? onAdd;

  @override
  Widget build(BuildContext context) {
    final add = ModuleAction(
      label: 'Add employee',
      icon: LucideIcons.plus,
      emphasis: ModuleActionEmphasis.primary,
      onPressed: onAdd,
      disabledReason: onAdd == null
          ? PeoplePermissions.manageDeniedReason
          : null,
    );
    final countValue = counts.value;
    return ModuleListScaffold<Employee>(
      eyebrow: 'Operations',
      title: 'People & crew',
      subtitle:
          'Employee directory and pay settings that feed attendance and payroll.',
      primaryAction: add,
      metrics: [
        MetricData(
          label: 'Active crew',
          value: countValue == null ? '—' : '${countValue.active}',
          note: 'Available for attendance',
          icon: LucideIcons.users,
        ),
        MetricData(
          label: 'Inactive',
          value: countValue == null ? '—' : '${countValue.inactive}',
          note: 'History kept',
          icon: LucideIcons.userX,
        ),
      ],
      recordsTitle: 'Employee directory',
      records: records,
      columns: _columns,
      rowKey: (employee) => employee.id,
      rowActionLabel: 'View details',
      onRowAction: onOpen,
      onRetry: onRetry,
      query: ModuleRecordsQuery(
        search: query.search,
        searchHint: 'Search name, role or phone',
        onSearchChanged: onSearchChanged,
        filters: ModuleOptionSet<PeopleFilter>(
          options: const [
            ModuleOption(value: PeopleFilter.all, label: 'All people'),
            ModuleOption(value: PeopleFilter.active, label: 'Active'),
            ModuleOption(value: PeopleFilter.inactive, label: 'Inactive'),
          ],
          selected: query.filter,
          onChanged: onFilterChanged,
        ),
        isFiltered: query.isFiltered,
        onClearFilters: () => onFilterChanged(PeopleFilter.all),
        onPageChanged: onPageChanged,
      ),
      emptyCopy: ModuleEmptyCopy(
        emptyTitle: 'No employees yet',
        emptyMessage: 'Add your crew to record attendance and run payroll.',
        emptyAction: onAdd == null ? null : add,
        noMatchTitle: 'No matching employees',
        noMatchMessage: 'No employees match this search or filter.',
      ),
    );
  }

  static final _columns = <RecordColumn<Employee>>[
    RecordColumn(
      label: 'Employee',
      width: 220,
      cell: (_, e) =>
          Text(e.fullName, maxLines: 2, overflow: TextOverflow.ellipsis),
    ),
    RecordColumn(
      label: 'Role',
      width: 150,
      cell: (_, e) =>
          Text(e.role ?? '—', maxLines: 1, overflow: TextOverflow.ellipsis),
    ),
    RecordColumn(
      label: 'Contact',
      width: 150,
      cell: (_, e) =>
          Text(e.phone ?? '—', maxLines: 1, overflow: TextOverflow.ellipsis),
    ),
    RecordColumn(
      label: 'Wage',
      width: 210,
      numeric: true,
      cell: (_, e) => Text(
        e.wageSummary,
        textAlign: TextAlign.end,
        style: AppTypography.amount,
      ),
    ),
    RecordColumn(
      label: 'Overtime basis',
      width: 200,
      numeric: true,
      cell: (_, e) => Text(
        e.overtimeSummary,
        textAlign: TextAlign.end,
        style: AppTypography.amount,
      ),
    ),
    RecordColumn(
      label: 'Status',
      width: 120,
      cell: (_, e) => StatusBadge(label: e.statusLabel, tone: e.statusTone),
    ),
  ];
}
