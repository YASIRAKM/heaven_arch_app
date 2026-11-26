import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_lookup.dart';

/// The short lists report filters pick from (clients, projects, vendors,
/// employees, vehicles, cash accounts). Read through the owning modules'
/// list endpoints, because those features have no domain layer yet.
// ignore: one_member_abstracts, a seam so the lists can be mocked.
abstract interface class ReportLookupRepository {
  FutureEither<ReportLookupResult> options(ReportLookupQuery query);
}
