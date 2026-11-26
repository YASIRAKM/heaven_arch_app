import 'package:freezed_annotation/freezed_annotation.dart';

part 'report_query.freezed.dart';

/// Period and filters for a report (`ReportQuery` in the API).
///
/// Dates are date-only (`DateTime.utc(y, m, d)`). A missing date lets the
/// server apply its default: `to` is today and `from` the first of that month,
/// in the business time zone.
@freezed
abstract class ReportQuery with _$ReportQuery {
  const factory ReportQuery({
    DateTime? from,
    DateTime? to,
    String? projectId,
    String? vendorId,
    String? employeeId,
    String? vehicleId,
    String? accountId,
  }) = _ReportQuery;
}

/// A statement for one record (a project or a vendor) over a [query].
@freezed
abstract class StatementParams with _$StatementParams {
  const factory StatementParams({
    required String subjectId,
    @Default(ReportQuery()) ReportQuery query,
  }) = _StatementParams;
}
