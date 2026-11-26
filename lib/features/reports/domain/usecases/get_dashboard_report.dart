import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/reports/domain/entities/dashboard_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_query.dart';
import 'package:heavens_architecture/features/reports/domain/repositories/reports_repository.dart';
import 'package:heavens_architecture/features/reports/domain/rules/report_rules.dart';

/// Loads the business summary (`GET /reports/dashboard`).
///
/// Returns the API's validation failure without a request when a mirrored
/// rule fails; otherwise the repository result unchanged.
final class GetDashboardReport
    implements UseCase<DashboardReport, ReportQuery> {
  const GetDashboardReport(this._repository);

  final ReportsRepository _repository;

  @override
  FutureEither<DashboardReport> call(ReportQuery params) async {
    final invalid = ReportRules.period(params.from, params.to);
    if (invalid != null) return Left(invalid);
    return _repository.dashboard(params);
  }
}
