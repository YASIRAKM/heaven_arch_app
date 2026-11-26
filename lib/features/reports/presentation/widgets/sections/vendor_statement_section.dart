import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/vendor_statement.dart';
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

/// A vendor statement: the vendor, payable figures, the server's payable
/// convention, every ledger entry and the bills listed for reference.
class VendorStatementSection extends StatelessWidget {
  const VendorStatementSection({required this.statement, super.key});

  final VendorStatement statement;

  @override
  Widget build(BuildContext context) {
    final vendor = statement.vendor;
    final ledger = statement.ledger;
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: SurfaceCard(
            title: 'Vendor',
            child: DetailFieldList(
              layout: DetailFieldLayout.grid,
              fields: [
                DetailField(label: 'Vendor', value: vendor.name),
                DetailField(label: 'Category', value: vendor.category),
                DetailField(label: 'Contact', value: vendor.contactPerson),
                DetailField(label: 'Phone', value: vendor.phone),
                DetailField(label: 'GSTIN', value: vendor.gstin),
                DetailField(
                  label: 'Remaining payable today',
                  value: formatMoney(vendor.remainingPayable),
                ),
              ],
            ),
          ),
        ),
        const ReportSliverGap(),
        SliverToBoxAdapter(
          child: MetricGrid(
            metrics: [
              MetricData(
                label: 'Opening payable',
                value: formatMoneyCompact(ledger.openingPayable),
                icon: LucideIcons.calendar,
              ),
              MetricData(
                label: 'Credits',
                value: formatMoneyCompact(ledger.credits),
                note: 'Bills and opening balance',
                icon: LucideIcons.arrowDownLeft,
              ),
              MetricData(
                label: 'Debits',
                value: formatMoneyCompact(ledger.debits),
                note: 'Payments and returns',
                icon: LucideIcons.arrowUpRight,
              ),
              MetricData(
                label: 'Closing payable',
                value: formatMoneyCompact(ledger.closingPayable),
                note: 'Owed to the vendor, not cash',
                icon: LucideIcons.receipt,
                tone: MetricTone.warning,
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
        ReportTableSliver<VendorLedgerEntry>(
          title: 'Ledger entries',
          rows: ledger.entries,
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
              label: 'Payable',
              numeric: true,
              cell: (_, row) => ReportAmount(row.runningPayable),
            ),
          ],
        ),
        const ReportSliverGap(),
        ReportTableSliver<VendorBillLine>(
          title: 'Bills in the period',
          subtitle: 'Bills of every status, for reference',
          rows: statement.bills,
          rowKey: (row) => row.billId,
          columns: [
            ReportTableColumn(
              label: 'Bill',
              cell: (_, row) => ReportCellText(row.billNumber),
            ),
            ReportTableColumn(
              label: 'Date',
              cell: (_, row) => Text(formatDate(row.billDate)),
            ),
            ReportTableColumn(
              label: 'Project',
              flex: 3,
              cell: (_, row) => ReportCellText(row.projectName ?? 'No project'),
            ),
            ReportTableColumn(
              label: 'Status',
              cell: (_, row) =>
                  StatusBadge(label: row.status.label, tone: row.status.tone),
            ),
            ReportTableColumn(
              label: 'Net',
              numeric: true,
              cell: (_, row) => ReportAmount(row.netAmount),
            ),
            ReportTableColumn(
              label: 'Returns',
              numeric: true,
              cell: (_, row) => ReportAmount(row.returns),
            ),
          ],
        ),
      ],
    );
  }
}
