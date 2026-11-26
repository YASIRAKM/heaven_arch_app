import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/reports/domain/entities/cashbook_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_labels.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/report_table.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/sections/report_section_parts.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The cashbook: opening, inflows, outflows, closing, the server's rule,
/// per-account figures and every movement with its reconciliation state.
class CashbookSection extends StatelessWidget {
  const CashbookSection({required this.report, super.key});

  final CashbookReport report;

  @override
  Widget build(BuildContext context) {
    final r = report;
    final unreconciled = r.entries
        .where((e) => e.reconciliationState == ReconciliationState.unreconciled)
        .length;
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: MetricGrid(
            metrics: [
              MetricData(
                label: 'Opening',
                value: formatMoneyCompact(r.opening),
                icon: LucideIcons.calendar,
              ),
              MetricData(
                label: 'Inflows',
                value: formatMoneyCompact(r.inflows),
                icon: LucideIcons.arrowDownLeft,
                tone: MetricTone.positive,
              ),
              MetricData(
                label: 'Outflows',
                value: formatMoneyCompact(r.outflows),
                icon: LucideIcons.arrowUpRight,
              ),
              MetricData(
                label: 'Closing',
                value: formatMoneyCompact(r.closing),
                note: unreconciled == 0
                    ? 'All movements reconciled'
                    : '$unreconciled movement${unreconciled == 1 ? '' : 's'} '
                          'not reconciled',
                icon: LucideIcons.wallet,
                tone: unreconciled == 0
                    ? MetricTone.neutral
                    : MetricTone.warning,
              ),
            ],
          ),
        ),
        const ReportSliverGap(),
        ReportExplanation(title: 'Cashbook rule', text: r.rule),
        const ReportSliverGap(),
        ReportTableSliver<CashbookAccountSummary>(
          title: 'By account',
          rows: r.accounts,
          rowKey: (row) => row.accountId,
          columns: [
            ReportTableColumn(
              label: 'Account',
              flex: 3,
              cell: (_, row) =>
                  ReportCellText('${row.name} · ${row.type.label}'),
            ),
            ReportTableColumn(
              label: 'Opening',
              numeric: true,
              cell: (_, row) => ReportAmount(row.opening),
            ),
            ReportTableColumn(
              label: 'Inflows',
              numeric: true,
              cell: (_, row) => ReportAmount(row.inflows),
            ),
            ReportTableColumn(
              label: 'Outflows',
              numeric: true,
              cell: (_, row) => ReportAmount(row.outflows),
            ),
            ReportTableColumn(
              label: 'Closing',
              numeric: true,
              cell: (_, row) => ReportAmount(row.closing),
            ),
          ],
        ),
        const ReportSliverGap(),
        ReportTableSliver<CashbookEntry>(
          title: 'Movements',
          rows: r.entries,
          rowKey: (row) => row.id,
          columns: [
            ReportTableColumn(
              label: 'Description',
              flex: 4,
              cell: (_, row) => ReportEntryDescription(
                description: row.description,
                isReversed: row.isReversed,
              ),
            ),
            ReportTableColumn(
              label: 'Date',
              cell: (_, row) => Text(formatDate(row.entryDate)),
            ),
            ReportTableColumn(
              label: 'Account',
              cell: (_, row) => ReportCellText(row.accountName),
            ),
            ReportTableColumn(
              label: 'In / out',
              cell: (_, row) => Text(row.direction.label),
            ),
            ReportTableColumn(
              label: 'Amount',
              numeric: true,
              cell: (_, row) => ReportAmount(row.amount),
            ),
            ReportTableColumn(
              label: 'Reconciliation',
              cell: (_, row) => StatusBadge(
                label: row.reconciliationState.label,
                tone: row.reconciliationState.tone,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
