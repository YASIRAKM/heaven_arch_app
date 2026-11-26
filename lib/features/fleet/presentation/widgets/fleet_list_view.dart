import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_report.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle.dart';
import 'package:heavens_architecture/features/fleet/presentation/fleet_labels.dart';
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

/// The vehicle register (React `ModuleDataPage` for `fleet`, UX 4.6): period
/// metrics, a callout that margin is vehicle-level, and a searchable,
/// filterable register joined with each vehicle's period totals. A failed
/// report or count read shows an inline notice with its own retry.
class FleetListView extends StatelessWidget {
  const FleetListView({
    required this.vehicles,
    required this.report,
    required this.activeVehicleCount,
    required this.search,
    required this.statusFilter,
    required this.onSearchChanged,
    required this.onStatusFilterChanged,
    required this.onPageChanged,
    required this.onOpenVehicle,
    required this.onChangePeriod,
    required this.onRetry,
    required this.onRetryReport,
    required this.onRetryActiveCount,
    this.onAddVehicle,
    this.onRecordEntry,
    super.key,
  });

  final AsyncValue<Paged<Vehicle>> vehicles;

  /// Period totals; per-vehicle figures show "—" while it loads or fails.
  final AsyncValue<FleetReport> report;
  final VoidCallback onRetryReport;
  final AsyncValue<int> activeVehicleCount;
  final VoidCallback onRetryActiveCount;
  final String search;
  final VehicleStatusFilter statusFilter;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<VehicleStatusFilter> onStatusFilterChanged;
  final ValueChanged<int> onPageChanged;
  final ValueChanged<Vehicle> onOpenVehicle;
  final VoidCallback onChangePeriod;
  final VoidCallback onRetry;

  /// Null when the role cannot add vehicles.
  final VoidCallback? onAddVehicle;

  /// Null when the role cannot record entries.
  final VoidCallback? onRecordEntry;

  static const _unavailable = 'Your role cannot change fleet records';

  @override
  Widget build(BuildContext context) {
    final report = this.report.value;
    final rows = {
      for (final row in report?.rows ?? <FleetReportRow>[]) row.vehicleId: row,
    };
    final addVehicle = ModuleAction(
      label: 'Add vehicle',
      icon: LucideIcons.plus,
      onPressed: onAddVehicle,
      disabledReason: onAddVehicle == null ? _unavailable : null,
    );
    return ModuleListScaffold<Vehicle>(
      eyebrow: 'Operations',
      title: 'Fleet & vehicles',
      subtitle:
          'Vehicle register, categorized operating entries and period margin.',
      primaryAction: ModuleAction(
        label: 'Record trip / cost',
        icon: LucideIcons.plus,
        emphasis: ModuleActionEmphasis.primary,
        onPressed: onRecordEntry,
        disabledReason: onRecordEntry == null ? _unavailable : null,
      ),
      secondaryActions: [addVehicle],
      metrics: _metrics(report),
      notices: [
        if (this.report.hasError)
          LoadNotice(
            subject: 'Period totals',
            error: this.report.error,
            retryLabel: 'Reload totals',
            onRetry: onRetryReport,
          ),
        if (activeVehicleCount.hasError)
          LoadNotice(
            subject: 'The active vehicle count',
            error: activeVehicleCount.error,
            retryLabel: 'Reload count',
            onRetry: onRetryActiveCount,
          ),
        Callout(
          message:
              'Vehicle margin is income minus vehicle costs for '
              '${_periodLabel(report)}. It is a vehicle-level figure, not '
              'project credit or company profit and loss.',
        ),
      ],
      recordsTitle: 'Vehicle register',
      records: vehicles,
      onRetry: onRetry,
      rowKey: (v) => v.id,
      rowActionLabel: 'View vehicle',
      onRowAction: onOpenVehicle,
      columns: _columns(rows, hasReport: report != null),
      toolbarTrailing: OutlinedButton.icon(
        onPressed: onChangePeriod,
        icon: const Icon(LucideIcons.calendarDays, size: 16),
        label: Text(_periodLabel(report)),
      ),
      query: ModuleRecordsQuery(
        search: search,
        searchHint: 'Search vehicle, registration or model',
        onSearchChanged: onSearchChanged,
        filters: ModuleOptionSet<VehicleStatusFilter>(
          options: [
            for (final f in VehicleStatusFilter.values)
              ModuleOption(value: f, label: f.label),
          ],
          selected: statusFilter,
          onChanged: onStatusFilterChanged,
        ),
        isFiltered:
            search.isNotEmpty || statusFilter != VehicleStatusFilter.all,
        onClearFilters: () {
          onSearchChanged('');
          onStatusFilterChanged(VehicleStatusFilter.all);
        },
        onPageChanged: onPageChanged,
      ),
      emptyCopy: ModuleEmptyCopy(
        emptyTitle: 'No vehicles yet',
        emptyMessage:
            'Add a vehicle to record its trips, rentals and running costs.',
        emptyAction: onAddVehicle == null ? null : addVehicle,
        noMatchMessage: 'No vehicles match this search or status.',
      ),
    );
  }

  List<MetricData> _metrics(FleetReport? report) {
    String money(Decimal? value) =>
        value == null ? '—' : formatMoneyCompact(value);
    // A value still on screen after a failed refresh keeps its note; the
    // notice above says the refresh failed.
    String note(AsyncValue<Object?> source, String text) => switch (source) {
      AsyncValue(hasValue: true) => text,
      AsyncError() => 'Not loaded',
      _ => text,
    };
    final count = switch (activeVehicleCount) {
      AsyncValue(value: final n?) => n.toString(),
      _ => '—',
    };
    return [
      MetricData(
        label: 'Active vehicles',
        value: count,
        note: note(activeVehicleCount, 'Vehicle register'),
        icon: LucideIcons.truck,
      ),
      MetricData(
        label: 'Period income',
        value: money(report?.totalIncome),
        note: note(this.report, 'Trip and rental entries'),
        icon: LucideIcons.arrowDownLeft,
        tone: MetricTone.positive,
      ),
      MetricData(
        label: 'Period costs',
        value: money(report?.totalExpenses),
        note: note(this.report, 'Fuel, driver, maintenance and other'),
        icon: LucideIcons.arrowUpRight,
      ),
      MetricData(
        label: 'Vehicle margin',
        value: money(report?.totalMargin),
        note: note(this.report, 'Not company profit/loss'),
        icon: LucideIcons.scale,
      ),
    ];
  }

  static String _periodLabel(FleetReport? report) => report == null
      ? 'this period'
      : '${formatDate(report.from)} – ${formatDate(report.to)}';

  static List<RecordColumn<Vehicle>> _columns(
    Map<String, FleetReportRow> rows, {
    required bool hasReport,
  }) {
    Widget amount(Vehicle v, Decimal Function(FleetReportRow r) pick) {
      final row = rows[v.id];
      final text = row != null
          ? formatMoneyCompact(pick(row))
          : hasReport
          ? formatMoneyCompact(Decimal.zero)
          : '—';
      return Text(text, style: AppTypography.amount);
    }

    return [
      RecordColumn(
        label: 'Vehicle',
        width: 220,
        cell: (_, v) => _TwoLine(title: v.name, subtitle: v.model),
      ),
      RecordColumn(
        label: 'Registration',
        width: 150,
        cell: (_, v) => Text(v.registrationNumber),
      ),
      RecordColumn(
        label: 'Type',
        width: 130,
        cell: (_, v) => Text(v.vehicleType ?? '—'),
      ),
      RecordColumn(
        label: 'Driver',
        width: 150,
        cell: (_, v) => Text(v.operatorName ?? '—'),
      ),
      RecordColumn(
        label: 'Income',
        width: 120,
        numeric: true,
        cell: (_, v) => amount(v, (r) => r.income),
      ),
      RecordColumn(
        label: 'Costs',
        width: 120,
        numeric: true,
        cell: (_, v) => amount(v, (r) => r.totalExpenses),
      ),
      RecordColumn(
        label: 'Margin',
        width: 120,
        numeric: true,
        cell: (_, v) => amount(v, (r) => r.margin),
      ),
      RecordColumn(
        label: 'Status',
        width: 120,
        cell: (_, v) => StatusBadge(label: v.status.label, tone: v.status.tone),
      ),
    ];
  }
}

class _TwoLine extends StatelessWidget {
  const _TwoLine({required this.title, this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final subtitle = this.subtitle;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
        if (subtitle != null && subtitle.isNotEmpty)
          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall,
          ),
      ],
    );
  }
}
