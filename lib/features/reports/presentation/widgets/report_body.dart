import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_result.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/sections/cashbook_section.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/sections/dashboard_section.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/sections/payroll_section.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/sections/profit_loss_section.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/sections/project_statement_section.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/sections/vehicle_section.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/sections/vendor_statement_section.dart';

/// The report-specific part of a preview, as a sliver. Exhaustive over
/// [ReportResult], so a new family is a compile error here.
class ReportBody extends StatelessWidget {
  const ReportBody({required this.result, super.key});

  final ReportResult result;

  @override
  Widget build(BuildContext context) => switch (result) {
    DashboardResult(:final report) => DashboardSection(report: report),
    ProjectStatementResult(:final report) => ProjectStatementSection(
      statement: report,
    ),
    VendorStatementResult(:final report) => VendorStatementSection(
      statement: report,
    ),
    PayrollResult(:final report) => PayrollSection(report: report),
    VehicleResult(:final report) => VehicleSection(report: report),
    CashbookResult(:final report) => CashbookSection(report: report),
    ProfitLossResult(:final report) => ProfitLossSection(report: report),
  };
}
