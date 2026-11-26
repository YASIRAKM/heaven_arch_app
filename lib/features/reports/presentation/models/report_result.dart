import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/reports/domain/entities/cashbook_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/dashboard_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/payroll_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/profit_loss_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/project_statement.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_meta.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_query.dart';
import 'package:heavens_architecture/features/reports/domain/entities/vehicle_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/vendor_statement.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_family.dart';

part 'report_result.freezed.dart';

/// Which report to load: the family and its period and filters. It is the
/// preview controller's family key, so it has value equality.
@freezed
abstract class ReportPreviewRequest with _$ReportPreviewRequest {
  const factory ReportPreviewRequest({
    required ReportFamily family,
    @Default(ReportQuery()) ReportQuery query,
  }) = _ReportPreviewRequest;
}

/// A loaded report of any family. Sealed, so the preview's body `switch` is
/// exhaustive.
@freezed
sealed class ReportResult with _$ReportResult {
  const ReportResult._();

  const factory ReportResult.dashboard(DashboardReport report) =
      DashboardResult;
  const factory ReportResult.projectStatement(ProjectStatement report) =
      ProjectStatementResult;
  const factory ReportResult.vendorStatement(VendorStatement report) =
      VendorStatementResult;
  const factory ReportResult.payroll(PayrollReport report) = PayrollResult;
  const factory ReportResult.vehicles(VehicleReport report) = VehicleResult;
  const factory ReportResult.cashbook(CashbookReport report) = CashbookResult;
  const factory ReportResult.profitLoss(ProfitLossReport report) =
      ProfitLossResult;

  /// The report's own statement of period, filters and inclusions.
  ReportMeta get meta => switch (this) {
    DashboardResult(:final report) => report.meta,
    ProjectStatementResult(:final report) => report.meta,
    VendorStatementResult(:final report) => report.meta,
    PayrollResult(:final report) => report.meta,
    VehicleResult(:final report) => report.meta,
    CashbookResult(:final report) => report.meta,
    ProfitLossResult(:final report) => report.meta,
  };
}
