import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor.dart';
import 'package:heavens_architecture/features/vendors/presentation/widgets/vendor_labels.dart';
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

/// Which vendors the directory lists. The API hides archived vendors unless
/// asked; it has no other status.
enum VendorDirectoryFilter { active, includingArchived }

/// The vendor directory (React `vendors` module, UX §4.11).
class VendorDirectoryView extends StatelessWidget {
  const VendorDirectoryView({
    required this.records,
    required this.filter,
    required this.search,
    required this.onSearchChanged,
    required this.onFilterChanged,
    required this.onPageChanged,
    required this.onOpenVendor,
    required this.onRetry,
    this.onAddVendor,
    super.key,
  });

  final AsyncValue<Paged<Vendor>> records;
  final VendorDirectoryFilter filter;
  final String search;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<VendorDirectoryFilter> onFilterChanged;
  final ValueChanged<int> onPageChanged;
  final ValueChanged<Vendor> onOpenVendor;
  final VoidCallback onRetry;

  /// Null when the role cannot add vendors (Owner and Administrator can).
  final VoidCallback? onAddVendor;

  static const title = 'Vendors & statements';

  @override
  Widget build(BuildContext context) {
    final add = ModuleAction(
      label: 'Add vendor',
      icon: LucideIcons.plus,
      emphasis: ModuleActionEmphasis.primary,
      onPressed: onAddVendor,
      disabledReason: onAddVendor == null
          ? 'Only owners and administrators can add vendors'
          : null,
    );
    final total = records.value?.totalCount;
    return ModuleListScaffold<Vendor>(
      eyebrow: 'Money',
      title: title,
      subtitle:
          'Supplier balances, source-linked activity and actual payments.',
      primaryAction: add,
      metrics: [
        MetricData(
          label: filter == VendorDirectoryFilter.active
              ? 'Active vendors'
              : 'Vendors',
          value: total == null ? '—' : '$total',
          note: search.isEmpty ? 'Supplier directory' : 'Matching your search',
          icon: LucideIcons.store,
        ),
      ],
      notices: const [
        Callout(
          message:
              'Statement balance = opening + increases − decreases. A vendor '
              'payment is separate from bill posting.',
        ),
      ],
      recordsTitle: 'Vendor directory',
      records: records,
      onRetry: onRetry,
      columns: _columns,
      rowKey: (vendor) => vendor.id,
      rowActionLabel: 'Open statement',
      onRowAction: onOpenVendor,
      query: ModuleRecordsQuery(
        search: search,
        searchHint: 'Search vendor, phone or contact',
        onSearchChanged: onSearchChanged,
        filters: ModuleOptionSet<VendorDirectoryFilter>(
          options: const [
            ModuleOption(
              value: VendorDirectoryFilter.active,
              label: 'Active',
            ),
            ModuleOption(
              value: VendorDirectoryFilter.includingArchived,
              label: 'Including archived',
            ),
          ],
          selected: filter,
          onChanged: onFilterChanged,
        ),
        isFiltered: search.isNotEmpty || filter != VendorDirectoryFilter.active,
        onClearFilters: () {
          onSearchChanged('');
          onFilterChanged(VendorDirectoryFilter.active);
        },
        onPageChanged: onPageChanged,
      ),
      emptyCopy: ModuleEmptyCopy(
        emptyTitle: 'No vendors yet',
        emptyMessage: 'Add a supplier to track bills, returns and payments.',
        emptyAction: onAddVendor == null ? null : add,
        noMatchTitle: 'No matching vendors',
        noMatchMessage: 'No vendor matches this search or filter.',
      ),
    );
  }

  static final List<RecordColumn<Vendor>> _columns = [
    RecordColumn(
      label: 'Vendor',
      width: 220,
      cell: (_, v) =>
          Text(v.name, maxLines: 2, overflow: TextOverflow.ellipsis),
    ),
    RecordColumn(
      label: 'Category',
      width: 140,
      cell: (_, v) => Text(
        v.category ?? '—',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    ),
    RecordColumn(
      label: 'Contact',
      width: 200,
      cell: (_, v) => Text(
        v.contactLine ?? '—',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    ),
    RecordColumn(
      label: 'Opening balance',
      width: 140,
      numeric: true,
      cell: (_, v) => Text(
        formatMoney(v.openingBalance),
        style: AppTypography.amount,
      ),
    ),
    RecordColumn(
      label: 'Current payable',
      width: 140,
      numeric: true,
      cell: (_, v) => Text(
        formatMoney(v.remainingPayable),
        style: AppTypography.amount,
      ),
    ),
    RecordColumn(
      label: 'Status',
      width: 120,
      cell: (_, v) => StatusBadge(label: v.statusLabel, tone: v.statusTone),
    ),
  ];
}
