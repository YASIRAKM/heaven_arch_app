import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/reports/domain/entities/payroll_report.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/report_table.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/sections/report_section_parts.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The payroll report: totals and one row per employee.
class PayrollSection extends StatelessWidget {
  const PayrollSection({required this.report, super.key});

  final PayrollReport report;

  @override
  Widget build(BuildContext context) {
    final r = report;
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: MetricGrid(
            metrics: [
              MetricData(
                label: 'Net pay',
                value: formatMoneyCompact(r.totalNet),
                note:
                    'Regular ${formatMoneyCompact(r.totalRegular)} · '
                    'OT ${formatMoneyCompact(r.totalOt)}',
                icon: LucideIcons.users,
              ),
              MetricData(
                label: 'Paid',
                value: formatMoneyCompact(r.totalPaid),
                icon: LucideIcons.check,
                tone: MetricTone.positive,
              ),
              MetricData(
                label: 'Pending',
                value: formatMoneyCompact(r.totalPending),
                icon: LucideIcons.clock3,
                tone: r.totalPending.sign > 0
                    ? MetricTone.warning
                    : MetricTone.neutral,
              ),
              MetricData(
                label: 'Recovered and deducted',
                value: formatMoneyCompact(r.totalAdvances + r.totalDeductions),
                note:
                    'Advances ${formatMoneyCompact(r.totalAdvances)} · '
                    'deductions ${formatMoneyCompact(r.totalDeductions)}',
                icon: LucideIcons.receipt,
              ),
            ],
          ),
        ),
        const ReportSliverGap(),
        ReportTableSliver<PayrollReportRow>(
          title: 'By employee',
          rows: r.rows,
          rowKey: (row) => row.employeeId,
          columns: [
            ReportTableColumn(
              label: 'Employee',
              flex: 3,
              cell: (_, row) => ReportCellText(row.employeeName),
            ),
            ReportTableColumn(
              label: 'Weeks',
              flex: 1,
              numeric: true,
              cell: (_, row) => Text('${row.weeks}'),
            ),
            ReportTableColumn(
              label: 'Units',
              flex: 1,
              numeric: true,
              cell: (_, row) => ReportQuantity(row.units),
            ),
            ReportTableColumn(
              label: 'OT hours',
              flex: 1,
              numeric: true,
              cell: (_, row) => ReportQuantity(row.overtimeHours),
            ),
            ReportTableColumn(
              label: 'Regular',
              numeric: true,
              cell: (_, row) => ReportAmount(row.regularPay),
            ),
            ReportTableColumn(
              label: 'OT pay',
              numeric: true,
              cell: (_, row) => ReportAmount(row.otPay),
            ),
            ReportTableColumn(
              label: 'Advances',
              numeric: true,
              cell: (_, row) => ReportAmount(row.advances),
            ),
            ReportTableColumn(
              label: 'Deductions',
              numeric: true,
              cell: (_, row) => ReportAmount(row.deductions),
            ),
            ReportTableColumn(
              label: 'Net',
              numeric: true,
              cell: (_, row) => ReportAmount(row.netPay),
            ),
            ReportTableColumn(
              label: 'Pending',
              numeric: true,
              cell: (_, row) => ReportAmount(row.pending),
            ),
          ],
        ),
      ],
    );
  }
}
