import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/reports/domain/entities/vehicle_report.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/report_table.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/sections/report_section_parts.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The vehicle report: income, costs by category and margin per vehicle.
class VehicleSection extends StatelessWidget {
  const VehicleSection({required this.report, super.key});

  final VehicleReport report;

  @override
  Widget build(BuildContext context) {
    final r = report;
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: MetricGrid(
            metrics: [
              MetricData(
                label: 'Income',
                value: formatMoneyCompact(r.totalIncome),
                icon: LucideIcons.arrowDownLeft,
                tone: MetricTone.positive,
              ),
              MetricData(
                label: 'Expenses',
                value: formatMoneyCompact(r.totalExpenses),
                icon: LucideIcons.arrowUpRight,
              ),
              MetricData(
                label: 'Margin',
                value: formatMoneyCompact(r.totalMargin),
                note: 'Vehicle level only, not company profit',
                icon: LucideIcons.truck,
                tone: r.totalMargin.sign < 0
                    ? MetricTone.warning
                    : MetricTone.neutral,
              ),
            ],
          ),
        ),
        const ReportSliverGap(),
        ReportTableSliver<VehicleReportRow>(
          title: 'By vehicle',
          rows: r.rows,
          rowKey: (row) => row.vehicleId,
          columns: [
            ReportTableColumn(
              label: 'Vehicle',
              flex: 3,
              cell: (_, row) => ReportCellText(
                '${row.vehicleName} · ${row.registrationNumber}',
              ),
            ),
            ReportTableColumn(
              label: 'Income',
              numeric: true,
              cell: (_, row) => ReportAmount(row.income),
            ),
            ReportTableColumn(
              label: 'Costs by category',
              flex: 4,
              cell: (_, row) => ReportCellText(
                row.expenses.isEmpty
                    ? 'No costs'
                    : [
                        for (final MapEntry(:key, :value)
                            in row.expenses.entries)
                          '$key ${formatMoney(value, omitZeroPaise: true)}',
                      ].join(' · '),
              ),
            ),
            ReportTableColumn(
              label: 'Expenses',
              numeric: true,
              cell: (_, row) => ReportAmount(row.totalExpenses),
            ),
            ReportTableColumn(
              label: 'Margin',
              numeric: true,
              cell: (_, row) => ReportAmount(row.margin),
            ),
          ],
        ),
      ],
    );
  }
}
