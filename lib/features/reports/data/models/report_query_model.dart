import 'package:heavens_architecture/core/network/query_parameters.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_query.dart';

/// Query parameters for a report request (`?from&to&projectId&...`), in the
/// shape `ReportQuery` binds. Blank values are dropped so the server applies
/// its defaults.
abstract final class ReportQueryModel {
  static Map<String, dynamic> toQueryParameters(ReportQuery query) =>
      buildQueryParameters(
        filters: {
          'from': query.from,
          'to': query.to,
          'projectId': query.projectId,
          'vendorId': query.vendorId,
          'employeeId': query.employeeId,
          'vehicleId': query.vehicleId,
          'accountId': query.accountId,
        },
      );
}
