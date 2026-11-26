import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/reports/data/datasources/report_lookup_remote_data_source.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_lookup.dart';
import 'package:heavens_architecture/features/reports/domain/repositories/report_lookup_repository.dart';

final class ReportLookupRepositoryImpl implements ReportLookupRepository {
  const ReportLookupRepositoryImpl(this._remote);

  final ReportLookupRemoteDataSource _remote;

  @override
  FutureEither<ReportLookupResult> options(ReportLookupQuery query) => guard(
    () async {
      final page = await _remote.options(query);
      return ReportLookupResult(
        options: [for (final m in page.items) m.toEntity()],
        totalCount: page.totalCount,
      );
    },
  );
}
