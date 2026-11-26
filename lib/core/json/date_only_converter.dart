import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:json_annotation/json_annotation.dart';

/// `DateOnly` (`yyyy-MM-dd`) as `DateTime.utc(y, m, d)`. Never converts zones.
final class DateOnlyConverter implements JsonConverter<DateTime, String> {
  const DateOnlyConverter();

  @override
  DateTime fromJson(String json) => DateOnly.parse(json);

  @override
  String toJson(DateTime object) => DateOnly.format(object);
}

/// [DateOnlyConverter] for nullable fields.
final class NullableDateOnlyConverter
    implements JsonConverter<DateTime?, String?> {
  const NullableDateOnlyConverter();

  @override
  DateTime? fromJson(String? json) =>
      json == null ? null : DateOnly.parse(json);

  @override
  String? toJson(DateTime? object) =>
      object == null ? null : DateOnly.format(object);
}
