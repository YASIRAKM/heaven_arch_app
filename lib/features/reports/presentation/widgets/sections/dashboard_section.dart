import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/reports/domain/entities/dashboard_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/profit_loss_report.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/report_table.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/sections/report_section_parts.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The business summary body: headline figures, the period's money measures
/// and recent audited activity.
class DashboardSection extends StatelessWidget {
  const DashboardSection({required this.report, super.key});

  final DashboardReport report;

  @override
  Widget build(BuildContext context) {
    final r = report;
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: MetricGrid(
            metrics: [
              MetricData(
                label: 'Active projects',
                value: '${r.activeProjects}',
                note: '${r.closedProjects} closed',
                icon: LucideIcons.folderOpen,
              ),
              MetricData(
                label: 'Cash closing balance',
                value: formatMoneyCompact(r.cashClosingBalance),
                note: 'All accounts at the end of the period',
                icon: LucideIcons.wallet,
              ),
              MetricData(
                label: 'Vendor payables',
                value: formatMoneyCompact(r.vendorPayablesOutstanding),
                note: 'Outstanding at the end of the period',
                icon: LucideIcons.receipt,
              ),
              MetricData(
                label: 'Profit / loss',
                value: formatMoneyCompact(r.profitLoss),
                note: 'On the profit and loss basis',
                icon: LucideIcons.chartNoAxesCombined,
                tone: r.profitLoss.sign < 0
                    ? MetricTone.warning
                    : MetricTone.positive,
              ),
              MetricData(
                label: 'Captures awaiting review',
                value: '${r.capturesAwaitingReview}',
                icon: LucideIcons.scanLine,
                tone: r.capturesAwaitingReview > 0
                    ? MetricTone.warning
                    : MetricTone.neutral,
              ),
              MetricData(
                label: 'Bills awaiting posting',
                value: '${r.billsAwaitingPosting}',
                icon: LucideIcons.fileText,
                tone: r.billsAwaitingPosting > 0
                    ? MetricTone.warning
                    : MetricTone.neutral,
              ),
              MetricData(
                label: 'Payroll pending',
                value: formatMoneyCompact(r.payrollPending),
                note: 'Approved, not yet paid',
                icon: LucideIcons.users,
              ),
            ],
          ),
        ),
        const ReportSliverGap(),
        AmountLinesSliver(
          title: 'Money in the period',
          subtitle: 'Each measure as the server computed it',
          lines: [
            AmountLine(
              label: 'Approved quotation value',
              amount: r.approvedQuotationValue,
            ),
            AmountLine(
              label: 'Client advances received',
              amount: r.clientAdvancesReceived,
            ),
            AmountLine(label: 'Material cost (net)', amount: r.materialCostNet),
            AmountLine(label: 'Wages paid', amount: r.laborPaid),
            AmountLine(label: 'Site expenses', amount: r.siteExpenses),
            AmountLine(label: 'Overhead', amount: r.overheadExpenses),
            AmountLine(label: 'Asset purchases', amount: r.assetPurchases),
            AmountLine(label: 'Vehicle income', amount: r.vehicleIncome),
            AmountLine(label: 'Vehicle expenses', amount: r.vehicleExpenses),
            AmountLine(label: 'Cash inflows', amount: r.cashInflows),
            AmountLine(label: 'Cash outflows', amount: r.cashOutflows),
          ],
        ),
        const ReportSliverGap(),
        ReportTableSliver<ReportActivity>(
          title: 'Recent activity',
          subtitle: 'The latest audited changes',
          emptyMessage: 'No recorded activity yet.',
          rows: r.recentActivity,
          rowKey: (row) => '${row.atUtc.toIso8601String()}-${row.entityId}',
          columns: [
            ReportTableColumn(
              label: 'Action',
              flex: 3,
              cell: (_, row) => ReportCellText(row.action),
            ),
            ReportTableColumn(
              label: 'When',
              flex: 3,
              cell: (_, row) => Text(formatDateTime(row.atUtc)),
            ),
            ReportTableColumn(
              label: 'Record',
              cell: (_, row) => ReportCellText(row.entityType),
            ),
            ReportTableColumn(
              label: 'Reason',
              flex: 3,
              cell: (_, row) => ReportCellText(row.reason ?? 'None given'),
            ),
          ],
        ),
      ],
    );
  }
}
