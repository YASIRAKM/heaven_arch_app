import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/presentation/models/client_profile_actions.dart';
import 'package:heavens_architecture/features/clients/presentation/models/clients_list_args.dart';
import 'package:heavens_architecture/features/clients/presentation/widgets/client_status_style.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_list_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';
import 'package:heavens_architecture/shared/widgets/module/module_records_card.dart';
import 'package:heavens_architecture/shared/widgets/records_table.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The client directory (React `ModuleDataPage` for `clients`).
///
/// A View: data and callbacks only. [onAddClient] is null when the role
/// cannot add clients; the button then shows why.
class ClientsListView extends StatelessWidget {
  const ClientsListView({
    required this.clients,
    required this.activeClientCount,
    required this.args,
    required this.onSearchChanged,
    required this.onFilterChanged,
    required this.onPageChanged,
    required this.onClearFilters,
    required this.onOpenClient,
    required this.onRetry,
    this.onAddClient,
    super.key,
  });

  final AsyncValue<Paged<Client>> clients;
  final AsyncValue<int> activeClientCount;
  final ClientsListArgs args;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<ClientListFilter> onFilterChanged;
  final ValueChanged<int> onPageChanged;
  final VoidCallback onClearFilters;
  final ValueChanged<Client> onOpenClient;
  final VoidCallback onRetry;
  final VoidCallback? onAddClient;

  static const subtitle =
      'Relationships, contacts and client-owned work in one place.';

  @override
  Widget build(BuildContext context) {
    final add = ModuleAction(
      label: 'Add client',
      icon: LucideIcons.plus,
      emphasis: ModuleActionEmphasis.primary,
      onPressed: onAddClient,
      disabledReason: onAddClient == null
          ? ClientProfileActions.roleReason
          : null,
    );
    return ModuleListScaffold<Client>(
      eyebrow: 'Clients',
      title: 'Clients',
      subtitle: subtitle,
      icon: LucideIcons.users,
      primaryAction: add,
      metrics: [_activeMetric(activeClientCount)],
      recordsTitle: 'Client directory',
      records: clients,
      onRetry: onRetry,
      columns: _columns,
      rowKey: (client) => client.id,
      rowActionLabel: 'Open profile',
      onRowAction: onOpenClient,
      mediumLayout: RecordsMediumLayout.table,
      query: ModuleRecordsQuery(
        search: args.search,
        searchHint: 'Search name, place or phone',
        onSearchChanged: onSearchChanged,
        filters: ModuleOptionSet<ClientListFilter>(
          options: const [
            ModuleOption(value: ClientListFilter.active, label: 'Active'),
            ModuleOption(value: ClientListFilter.all, label: 'All clients'),
          ],
          selected: args.filter,
          onChanged: onFilterChanged,
        ),
        isFiltered: args.isFiltered,
        onClearFilters: onClearFilters,
        onPageChanged: onPageChanged,
      ),
      emptyCopy: ModuleEmptyCopy(
        emptyTitle: 'No clients yet',
        emptyMessage: 'Add your first client to start a project.',
        emptyAction: onAddClient == null ? null : add,
        noMatchTitle: 'No matching clients',
        noMatchMessage: 'Try a different name, place or phone number.',
      ),
    );
  }

  static MetricData _activeMetric(AsyncValue<int> count) => MetricData(
    label: 'Active clients',
    value: switch (count) {
      AsyncValue(:final int value) => '$value',
      _ => '—',
    },
    note: count.hasError && !count.hasValue
        ? 'Could not load the count'
        : 'Not archived, visible to you',
    icon: LucideIcons.users,
  );

  static final _columns = <RecordColumn<Client>>[
    RecordColumn(
      label: 'Client',
      width: 240,
      cell: (_, c) =>
          Text(c.name, maxLines: 2, overflow: TextOverflow.ellipsis),
    ),
    RecordColumn(
      label: 'Contact',
      width: 280,
      cell: (_, c) => Text(
        clientContactLine(c) ?? 'Not provided',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    ),
    RecordColumn(
      label: 'Place',
      width: 180,
      cell: (_, c) => Text(
        c.place ?? 'Not provided',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    ),
    RecordColumn(
      label: 'Projects',
      width: 110,
      numeric: true,
      cell: (_, c) => Text('${c.projectCount}'),
    ),
    RecordColumn(
      label: 'Status',
      width: 140,
      cell: (_, c) {
        final standing = ClientStanding.of(c);
        return StatusBadge(label: standing.label, tone: standing.tone);
      },
    ),
  ];
}
