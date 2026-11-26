import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';

/// Links the project workspace opens: signed file links, and the query of
/// the handoffs to Quotations and Reports. Keys come from `routes.dart`.
abstract final class ProjectLinks {
  /// Makes a server-relative signed link (`/api/v1/files/…?token=…`)
  /// absolute against [apiBaseUrl]. An absolute link is returned unchanged.
  /// The result is used at once and never stored: signed links expire.
  static Uri resolve(String apiBaseUrl, String link) {
    final parsed = Uri.parse(link);
    if (parsed.hasScheme) return parsed;
    final base = Uri.tryParse(apiBaseUrl);
    if (base == null || !base.hasScheme) return parsed;
    return base.resolveUri(parsed);
  }

  /// `/money/quotations?projectId=…`.
  static Map<String, String> quotationsQuery(String projectId) => {
    QuotationsQueryKeys.projectId: projectId,
  };

  /// `/money/reports?report=projectStatement&clientId=…&projectId=…`, with
  /// the ledger's range when one is set (otherwise Reports uses its default
  /// period).
  static Map<String, String> statementQuery({
    required String projectId,
    required String clientId,
    DateTime? from,
    DateTime? to,
  }) => {
    ReportsQueryKeys.report: ReportsQueryKeys.projectStatementValue,
    ReportsQueryKeys.clientId: clientId,
    ReportsQueryKeys.projectId: projectId,
    if (from != null) ReportsQueryKeys.from: DateOnly.format(from),
    if (to != null) ReportsQueryKeys.to: DateOnly.format(to),
  };
}
