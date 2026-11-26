import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_meta.dart';

part 'report_meta_model.freezed.dart';
part 'report_meta_model.g.dart';

/// Wire form of `ReportMeta`.
@freezed
abstract class ReportMetaModel with _$ReportMetaModel {
  const factory ReportMetaModel({
    @DateOnlyConverter() required DateTime from,
    @DateOnlyConverter() required DateTime to,
    required String timeZoneId,
    required String currency,
    required Map<String, String> filters,
    required List<String> includes,
    @UtcDateTimeConverter() required DateTime generatedAtUtc,
  }) = _ReportMetaModel;

  const ReportMetaModel._();

  factory ReportMetaModel.fromJson(Map<String, dynamic> json) =>
      _$ReportMetaModelFromJson(json);

  ReportMeta toEntity() => ReportMeta(
    from: from,
    to: to,
    timeZoneId: timeZoneId,
    currency: currency,
    filters: Map.unmodifiable(filters),
    includes: List.unmodifiable(includes),
    generatedAtUtc: generatedAtUtc,
  );
}
