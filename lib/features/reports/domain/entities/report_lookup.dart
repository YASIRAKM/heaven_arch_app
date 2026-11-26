import 'package:freezed_annotation/freezed_annotation.dart';

part 'report_lookup.freezed.dart';

/// Which list a report filter picks from.
enum ReportLookupKind { client, project, vendor, employee, vehicle, account }

/// A filter list request. [clientId] narrows projects to one client, as the
/// UX spec asks ("selecting client scopes projects"). [search] is the text
/// the user typed; the server matches it, so records beyond the first page
/// can still be found.
@freezed
abstract class ReportLookupQuery with _$ReportLookupQuery {
  const factory ReportLookupQuery({
    required ReportLookupKind kind,
    String? clientId,
    @Default('') String search,
  }) = _ReportLookupQuery;
}

/// One choice for a report filter: a record id with its display name and a
/// short detail (place, category, registration, ...). [isArchived] marks an
/// archived client, project or vendor, which a statement may still cover.
@freezed
abstract class ReportLookupOption with _$ReportLookupOption {
  const factory ReportLookupOption({
    required String id,
    required String label,
    String? detail,
    @Default(false) bool isArchived,
  }) = _ReportLookupOption;
}

/// The choices one lookup request returned. [totalCount] is the server's
/// count of every match, so a picker can say when it shows only part.
@freezed
abstract class ReportLookupResult with _$ReportLookupResult {
  const factory ReportLookupResult({
    required List<ReportLookupOption> options,
    required int totalCount,
  }) = _ReportLookupResult;

  const ReportLookupResult._();

  /// More records match than the server returned in one page.
  bool get isPartial => totalCount > options.length;
}
