import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_query.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_family.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_result.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/reports_providers.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/unwrap_result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'report_preview_controller.g.dart';

/// Loads one report for the preview. Read-only; a new filter is a new
/// [ReportPreviewRequest] and therefore a new provider instance.
@Riverpod(retry: noAutoRetry)
class ReportPreviewController extends _$ReportPreviewController {
  @override
  Future<ReportResult> build(ReportPreviewRequest request) async {
    ref.watch(ledgerRevisionProvider);
    final query = request.query;
    switch (request.family) {
      case ReportFamily.dashboard:
        final useCase = ref.watch(getDashboardReportProvider);
        return _result(await useCase(query), ReportResult.dashboard);
      case ReportFamily.projectStatement:
        final useCase = ref.watch(getProjectStatementProvider);
        final params = _statement(query.projectId, 'projectId', query);
        return _result(await useCase(params), ReportResult.projectStatement);
      case ReportFamily.vendorStatement:
        final useCase = ref.watch(getVendorStatementProvider);
        final params = _statement(query.vendorId, 'vendorId', query);
        return _result(await useCase(params), ReportResult.vendorStatement);
      case ReportFamily.payroll:
        final useCase = ref.watch(getPayrollReportProvider);
        return _result(await useCase(query), ReportResult.payroll);
      case ReportFamily.vehicles:
        final useCase = ref.watch(getVehicleReportProvider);
        return _result(await useCase(query), ReportResult.vehicles);
      case ReportFamily.cashbook:
        final useCase = ref.watch(getCashbookReportProvider);
        return _result(await useCase(query), ReportResult.cashbook);
      case ReportFamily.profitLoss:
        final useCase = ref.watch(getProfitLossReportProvider);
        return _result(await useCase(query), ReportResult.profitLoss);
    }
  }

  static ReportResult _result<R>(
    Either<Failure, R> result,
    ReportResult Function(R report) wrap,
  ) => wrap(unwrapOrThrow(result));

  /// The page asks for the subject before loading, so a missing id here is
  /// reported in the API's own validation shape rather than sent.
  static StatementParams _statement(
    String? subjectId,
    String field,
    ReportQuery query,
  ) {
    if (subjectId == null) {
      Error.throwWithStackTrace(
        Failure.validation(
          message: 'One or more fields are invalid.',
          fields: {
            field: ['$field is required.'],
          },
        ),
        StackTrace.current,
      );
    }
    return StatementParams(subjectId: subjectId, query: query);
  }
}
