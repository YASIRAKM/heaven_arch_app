import 'package:json_annotation/json_annotation.dart';

/// `*Utc` timestamps as UTC [DateTime]. Convert to local only for display.
///
/// A value without a zone designator is read as UTC, because `DateTime.parse`
/// would otherwise treat it as local time.
final class UtcDateTimeConverter implements JsonConverter<DateTime, String> {
  const UtcDateTimeConverter();

  @override
  DateTime fromJson(String json) => utcFromJson(json);

  @override
  String toJson(DateTime object) => object.toUtc().toIso8601String();
}

/// [UtcDateTimeConverter] for nullable fields.
final class NullableUtcDateTimeConverter
    implements JsonConverter<DateTime?, String?> {
  const NullableUtcDateTimeConverter();

  @override
  DateTime? fromJson(String? json) => json == null ? null : utcFromJson(json);

  @override
  String? toJson(DateTime? object) => object?.toUtc().toIso8601String();
}

final _zone = RegExp(r'(Z|[+-]\d{2}:?\d{2})$', caseSensitive: false);

DateTime utcFromJson(String json) {
  final value = json.trim();
  final hasTime = value.contains('T') || value.contains(' ');
  final withZone = hasTime && !_zone.hasMatch(value) ? '${value}Z' : value;
  return DateTime.parse(withZone).toUtc();
}
