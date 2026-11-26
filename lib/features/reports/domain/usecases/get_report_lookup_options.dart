import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_lookup.dart';
import 'package:heavens_architecture/features/reports/domain/repositories/report_lookup_repository.dart';

/// Loads the choices for one report filter.
final class GetReportLookupOptions
    implements UseCase<ReportLookupResult, ReportLookupQuery> {
  const GetReportLookupOptions(this._repository);

  final ReportLookupRepository _repository;

  @override
  FutureEither<ReportLookupResult> call(ReportLookupQuery params) =>
      _repository.options(params);
}
