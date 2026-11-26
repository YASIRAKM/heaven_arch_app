import 'package:freezed_annotation/freezed_annotation.dart';

part 'report_meta.freezed.dart';

/// What every report states about itself (`ReportMeta` in the API): the
/// resolved period, time zone, currency, filters applied, what it includes or
/// excludes, and when it was generated. Shown as sent.
@freezed
abstract class ReportMeta with _$ReportMeta {
  const factory ReportMeta({
    /// Date-only, inclusive.
    required DateTime from,

    /// Date-only, inclusive.
    required DateTime to,
    required String timeZoneId,
    required String currency,

    /// Filter name (`projectId`, `vendorId`, ...) to its value.
    required Map<String, String> filters,

    /// Server lines describing inclusions and exclusions.
    required List<String> includes,
    required DateTime generatedAtUtc,
  }) = _ReportMeta;
}
