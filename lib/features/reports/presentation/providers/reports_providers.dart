import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/reports/data/datasources/exports_remote_data_source.dart';
import 'package:heavens_architecture/features/reports/data/datasources/report_lookup_remote_data_source.dart';
import 'package:heavens_architecture/features/reports/data/datasources/reports_remote_data_source.dart';
import 'package:heavens_architecture/features/reports/data/repositories/exports_repository_impl.dart';
import 'package:heavens_architecture/features/reports/data/repositories/report_lookup_repository_impl.dart';
import 'package:heavens_architecture/features/reports/data/repositories/reports_repository_impl.dart';
import 'package:heavens_architecture/features/reports/domain/repositories/exports_repository.dart';
import 'package:heavens_architecture/features/reports/domain/repositories/report_lookup_repository.dart';
import 'package:heavens_architecture/features/reports/domain/repositories/reports_repository.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/create_export.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/create_share.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/get_cashbook_report.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/get_dashboard_report.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/get_export.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/get_payroll_report.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/get_profit_loss_report.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/get_project_statement.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/get_report_lookup_options.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/get_vehicle_report.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/get_vendor_statement.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/list_exports.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/list_shares.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/revoke_share.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'reports_providers.g.dart';

// Composition root for the reports feature: data sources, repositories and
// use cases. The only place that names concrete `data/` classes.

@riverpod
ReportsRemoteDataSource reportsRemoteDataSource(Ref ref) =>
    ReportsRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
ExportsRemoteDataSource exportsRemoteDataSource(Ref ref) =>
    ExportsRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
ReportLookupRemoteDataSource reportLookupRemoteDataSource(Ref ref) =>
    ReportLookupRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
ReportsRepository reportsRepository(Ref ref) =>
    ReportsRepositoryImpl(ref.watch(reportsRemoteDataSourceProvider));

@riverpod
ExportsRepository exportsRepository(Ref ref) =>
    ExportsRepositoryImpl(ref.watch(exportsRemoteDataSourceProvider));

@riverpod
ReportLookupRepository reportLookupRepository(Ref ref) =>
    ReportLookupRepositoryImpl(ref.watch(reportLookupRemoteDataSourceProvider));

@riverpod
GetDashboardReport getDashboardReport(Ref ref) =>
    GetDashboardReport(ref.watch(reportsRepositoryProvider));

@riverpod
GetProjectStatement getProjectStatement(Ref ref) =>
    GetProjectStatement(ref.watch(reportsRepositoryProvider));

@riverpod
GetVendorStatement getVendorStatement(Ref ref) =>
    GetVendorStatement(ref.watch(reportsRepositoryProvider));

@riverpod
GetPayrollReport getPayrollReport(Ref ref) =>
    GetPayrollReport(ref.watch(reportsRepositoryProvider));

@riverpod
GetVehicleReport getVehicleReport(Ref ref) =>
    GetVehicleReport(ref.watch(reportsRepositoryProvider));

@riverpod
GetCashbookReport getCashbookReport(Ref ref) =>
    GetCashbookReport(ref.watch(reportsRepositoryProvider));

@riverpod
GetProfitLossReport getProfitLossReport(Ref ref) =>
    GetProfitLossReport(ref.watch(reportsRepositoryProvider));

@riverpod
CreateExport createExport(Ref ref) =>
    CreateExport(ref.watch(exportsRepositoryProvider));

@riverpod
ListExports listExports(Ref ref) =>
    ListExports(ref.watch(exportsRepositoryProvider));

@riverpod
GetExport getExport(Ref ref) => GetExport(ref.watch(exportsRepositoryProvider));

@riverpod
ListShares listShares(Ref ref) =>
    ListShares(ref.watch(exportsRepositoryProvider));

@riverpod
CreateShare createShare(Ref ref) =>
    CreateShare(ref.watch(exportsRepositoryProvider));

@riverpod
RevokeShare revokeShare(Ref ref) =>
    RevokeShare(ref.watch(exportsRepositoryProvider));

@riverpod
GetReportLookupOptions getReportLookupOptions(Ref ref) =>
    GetReportLookupOptions(ref.watch(reportLookupRepositoryProvider));
