import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/features/reports/data/models/cashbook_report_model.dart';
import 'package:heavens_architecture/features/reports/data/models/dashboard_report_model.dart';
import 'package:heavens_architecture/features/reports/data/models/payroll_report_model.dart';
import 'package:heavens_architecture/features/reports/data/models/profit_loss_report_model.dart';
import 'package:heavens_architecture/features/reports/data/models/project_statement_model.dart';
import 'package:heavens_architecture/features/reports/data/models/report_query_model.dart';
import 'package:heavens_architecture/features/reports/data/models/vehicle_report_model.dart';
import 'package:heavens_architecture/features/reports/data/models/vendor_statement_model.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_query.dart';

/// `/reports` endpoints. Throws `ServerException` / `NetworkException`.
abstract interface class ReportsRemoteDataSource {
  Future<DashboardReportModel> dashboard(ReportQuery query);

  Future<ProjectStatementModel> projectStatement(StatementParams params);

  Future<VendorStatementModel> vendorStatement(StatementParams params);

  Future<PayrollReportModel> payroll(ReportQuery query);

  Future<VehicleReportModel> vehicles(ReportQuery query);

  Future<CashbookReportModel> cashbook(ReportQuery query);

  Future<ProfitLossReportModel> profitLoss(ReportQuery query);
}

final class ReportsRemoteDataSourceImpl implements ReportsRemoteDataSource {
  const ReportsRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  Future<Object?> _get(String path, ReportQuery query) => _client.get<Object?>(
    path,
    queryParameters: ReportQueryModel.toQueryParameters(query),
  );

  @override
  Future<DashboardReportModel> dashboard(ReportQuery query) async =>
      unwrapObject(
        await _get('reports/dashboard', query),
        DashboardReportModel.fromJson,
      );

  @override
  Future<ProjectStatementModel> projectStatement(
    StatementParams params,
  ) async => unwrapObject(
    await _get(
      'reports/projects/${Uri.encodeComponent(params.subjectId)}/statement',
      // The path carries the project; the server sets the filter itself.
      params.query.copyWith(projectId: null),
    ),
    ProjectStatementModel.fromJson,
  );

  @override
  Future<VendorStatementModel> vendorStatement(StatementParams params) async =>
      unwrapObject(
        await _get(
          'reports/vendors/${Uri.encodeComponent(params.subjectId)}/statement',
          params.query.copyWith(vendorId: null),
        ),
        VendorStatementModel.fromJson,
      );

  @override
  Future<PayrollReportModel> payroll(ReportQuery query) async => unwrapObject(
    await _get('reports/payroll', query),
    PayrollReportModel.fromJson,
  );

  @override
  Future<VehicleReportModel> vehicles(ReportQuery query) async => unwrapObject(
    await _get('reports/vehicles', query),
    VehicleReportModel.fromJson,
  );

  @override
  Future<CashbookReportModel> cashbook(ReportQuery query) async => unwrapObject(
    await _get('reports/cashbook', query),
    CashbookReportModel.fromJson,
  );

  @override
  Future<ProfitLossReportModel> profitLoss(ReportQuery query) async =>
      unwrapObject(
        await _get('reports/profit-loss', query),
        ProfitLossReportModel.fromJson,
      );
}
