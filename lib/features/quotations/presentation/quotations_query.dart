import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_list_filter.dart';

/// Builds the quotations list query (`/money/quotations?projectId=&status=`).
/// View-defining filters live in the query so they survive a web refresh
/// (`f11-shell.md` routing pattern, rule 5). The key names are declared in
/// `routes.dart` ([QuotationsQueryKeys]).
abstract final class QuotationsQuery {
  /// The query for a project and filter; "all" and no project are omitted.
  static Map<String, String> build({
    required String? projectId,
    required QuotationListFilter filter,
  }) => {
    if (projectId != null && projectId.isNotEmpty)
      QuotationsQueryKeys.projectId: projectId,
    if (filter != QuotationListFilter.all)
      QuotationsQueryKeys.status: filter.name,
  };
}
