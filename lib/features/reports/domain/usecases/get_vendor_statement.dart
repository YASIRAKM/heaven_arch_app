import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_query.dart';
import 'package:heavens_architecture/features/reports/domain/entities/vendor_statement.dart';
import 'package:heavens_architecture/features/reports/domain/repositories/reports_repository.dart';
import 'package:heavens_architecture/features/reports/domain/rules/report_rules.dart';

/// Loads a vendor statement (`GET /reports/vendors/{vendorId}/statement`).
///
/// Returns the API's validation failure without a request when a mirrored
/// rule fails; otherwise the repository result unchanged.
final class GetVendorStatement
    implements UseCase<VendorStatement, StatementParams> {
  const GetVendorStatement(this._repository);

  final ReportsRepository _repository;

  @override
  FutureEither<VendorStatement> call(StatementParams params) async {
    final invalid = ReportRules.period(params.query.from, params.query.to);
    if (invalid != null) return Left(invalid);
    return _repository.vendorStatement(params);
  }
}
