import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/reports/data/datasources/reports_remote_data_source.dart';
import 'package:heavens_architecture/features/reports/domain/entities/cashbook_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/dashboard_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/payroll_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/profit_loss_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/project_statement.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_query.dart';
import 'package:heavens_architecture/features/reports/domain/entities/vehicle_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/vendor_statement.dart';
import 'package:heavens_architecture/features/reports/domain/repositories/reports_repository.dart';

final class ReportsRepositoryImpl implements ReportsRepository {
  const ReportsRepositoryImpl(this._remote);

  final ReportsRemoteDataSource _remote;

  @override
  FutureEither<DashboardReport> dashboard(ReportQuery query) =>
      guard(() async => (await _remote.dashboard(query)).toEntity());

  @override
  FutureEither<ProjectStatement> projectStatement(StatementParams params) =>
      guard(() async => (await _remote.projectStatement(params)).toEntity());

  @override
  FutureEither<VendorStatement> vendorStatement(StatementParams params) =>
      guard(() async => (await _remote.vendorStatement(params)).toEntity());

  @override
  FutureEither<PayrollReport> payroll(ReportQuery query) =>
      guard(() async => (await _remote.payroll(query)).toEntity());

  @override
  FutureEither<VehicleReport> vehicles(ReportQuery query) =>
      guard(() async => (await _remote.vehicles(query)).toEntity());

  @override
  FutureEither<CashbookReport> cashbook(ReportQuery query) =>
      guard(() async => (await _remote.cashbook(query)).toEntity());

  @override
  FutureEither<ProfitLossReport> profitLoss(ReportQuery query) =>
      guard(() async => (await _remote.profitLoss(query)).toEntity());
}
