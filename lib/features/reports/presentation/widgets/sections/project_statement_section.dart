import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/reports/domain/entities/project_statement.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_labels.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/report_table.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/sections/report_section_parts.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// A project statement: the project, its ledger figures, the server's sign
/// convention, totals by kind and every entry with the running balance.
class ProjectStatementSection extends StatelessWidget {
  const ProjectStatementSection({required this.statement, super.key});

  final ProjectStatement statement;

  @override
  Widget build(BuildContext context) {
    final project = statement.project;
    final ledger = statement.ledger;
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: SurfaceCard(
            title: 'Project',
            child: DetailFieldList(
              layout: DetailFieldLayout.grid,
              fields: [
                DetailField(label: 'Project', value: project.name),
                DetailField(label: 'Client', value: project.clientName),
                DetailField(
                  label: 'Status',
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: StatusBadge(
                      label: project.status.label,
                      tone: project.status.tone,
                    ),
                  ),
                ),
                DetailField(label: 'Place', value: project.place),
                DetailField(label: 'Site address', value: project.siteAddress),
              ],
            ),
          ),
        ),
        const ReportSliverGap(),
        SliverToBoxAdapter(
          child: MetricGrid(
            metrics: [
              MetricData(
                label: 'Opening balance',
                value: formatMoneyCompact(ledger.opening),
                icon: LucideIcons.calendar,
              ),
              MetricData(
                label: 'Credits',
                value: formatMoneyCompact(ledger.credits),
                icon: LucideIcons.arrowDownLeft,
                tone: MetricTone.positive,
              ),
              MetricData(
                label: 'Debits',
                value: formatMoneyCompact(ledger.debits),
                icon: LucideIcons.arrowUpRight,
              ),
              MetricData(
                label: 'Closing balance',
                value: formatMoneyCompact(ledger.closing),
                note: 'Project credit, not cash',
                icon: LucideIcons.wallet,
                tone: ledger.closing.sign < 0
                    ? MetricTone.warning
                    : MetricTone.neutral,
              ),
            ],
          ),
        ),
        const ReportSliverGap(),
        ReportExplanation(
          title: 'How to read this ledger',
          text: ledger.signConvention,
        ),
        const ReportSliverGap(),
        ReportTableSliver<LedgerKindTotal>(
          title: 'Totals by kind',
          rows: statement.byKind,
          rowKey: (row) => row.kind,
          columns: [
            ReportTableColumn(
              label: 'Kind',
              flex: 3,
              cell: (_, row) => ReportCellText(row.kind),
            ),
            ReportTableColumn(
              label: 'Credits',
              numeric: true,
              cell: (_, row) => ReportAmount(row.credits),
            ),
            ReportTableColumn(
              label: 'Debits',
              numeric: true,
              cell: (_, row) => ReportAmount(row.debits),
            ),
            ReportTableColumn(
              label: 'Entries',
              flex: 1,
              numeric: true,
              cell: (_, row) => Text('${row.count}'),
            ),
          ],
        ),
        const ReportSliverGap(),
        ReportTableSliver<ProjectLedgerEntry>(
          title: 'Ledger entries',
          rows: ledger.entries,
          rowKey: (row) => row.id,
          footnote:
              'Reversed entries stay on the ledger with a matching reversal; '
              'nothing is edited or deleted.',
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
              label: 'Kind',
              cell: (_, row) => ReportCellText(row.kind.label),
            ),
            ReportTableColumn(
              label: 'Credit',
              numeric: true,
              cell: (_, row) => row.direction == LedgerDirection.credit
                  ? ReportAmount(row.amount)
                  : const Text('—'),
            ),
            ReportTableColumn(
              label: 'Debit',
              numeric: true,
              cell: (_, row) => row.direction == LedgerDirection.debit
                  ? ReportAmount(row.amount)
                  : const Text('—'),
            ),
            ReportTableColumn(
              label: 'Balance',
              numeric: true,
              cell: (_, row) => ReportAmount(row.runningBalance),
            ),
          ],
        ),
      ],
    );
  }
}
