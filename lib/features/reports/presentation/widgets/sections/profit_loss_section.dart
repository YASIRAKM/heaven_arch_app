import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/reports/domain/entities/profit_loss_report.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/sections/report_section_parts.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Profit and loss: the server's basis, totals and result, revenue and
/// expense lines, and the cash movements kept out of it.
class ProfitLossSection extends StatelessWidget {
  const ProfitLossSection({required this.report, super.key});

  final ProfitLossReport report;

  @override
  Widget build(BuildContext context) {
    final r = report;
    final isLoss = r.profitLoss.sign < 0;
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: MetricGrid(
            metrics: [
              MetricData(
                label: 'Revenue',
                value: formatMoneyCompact(r.totalRevenue),
                icon: LucideIcons.arrowDownLeft,
              ),
              MetricData(
                label: 'Expenses',
                value: formatMoneyCompact(r.totalExpenses),
                icon: LucideIcons.arrowUpRight,
              ),
              MetricData(
                label: isLoss ? 'Loss' : 'Profit',
                value: formatMoneyCompact(r.profitLoss),
                note: 'Revenue − expenses on the basis below',
                icon: LucideIcons.chartNoAxesCombined,
                tone: isLoss ? MetricTone.warning : MetricTone.positive,
              ),
            ],
          ),
        ),
        const ReportSliverGap(),
        ReportExplanation(title: 'Basis', text: r.basis),
        const ReportSliverGap(),
        AmountLinesSliver(
          title: 'Revenue',
          lines: r.revenue,
          footnote: 'Total revenue ${formatMoney(r.totalRevenue)}',
        ),
        const ReportSliverGap(),
        AmountLinesSliver(
          title: 'Expenses',
          lines: r.expenses,
          footnote: 'Total expenses ${formatMoney(r.totalExpenses)}',
        ),
        const ReportSliverGap(),
        AmountLinesSliver(
          title: 'Excluded from profit and loss',
          subtitle: 'Cash movements and capital items, listed for clarity',
          lines: r.excludedFromProfitLoss,
        ),
      ],
    );
  }
}
