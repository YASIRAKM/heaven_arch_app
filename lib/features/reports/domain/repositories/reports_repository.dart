import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/reports/domain/entities/cashbook_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/dashboard_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/payroll_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/profit_loss_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/project_statement.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_query.dart';
import 'package:heavens_architecture/features/reports/domain/entities/vehicle_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/vendor_statement.dart';

/// Read-only reports (`/reports`). Every figure is computed by the server.
abstract interface class ReportsRepository {
  /// Owner and Administrator only.
  FutureEither<DashboardReport> dashboard(ReportQuery query);

  /// Any member; 404 for a project the caller is not assigned to.
  FutureEither<ProjectStatement> projectStatement(StatementParams params);

  /// Owner and Administrator only.
  FutureEither<VendorStatement> vendorStatement(StatementParams params);

  /// Owner and Administrator only. Uses `employeeId`.
  FutureEither<PayrollReport> payroll(ReportQuery query);

  /// Owner and Administrator only. Uses `vehicleId` and `projectId`.
  FutureEither<VehicleReport> vehicles(ReportQuery query);

  /// Owner and Administrator only. Uses `accountId`.
  FutureEither<CashbookReport> cashbook(ReportQuery query);

  /// Any member with `projectId`; business-wide for Owner and Administrator.
  FutureEither<ProfitLossReport> profitLoss(ReportQuery query);
}
