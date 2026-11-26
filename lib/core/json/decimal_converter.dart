import 'package:decimal/decimal.dart';
import 'package:json_annotation/json_annotation.dart';

/// Money, quantity and rate as [Decimal].
///
/// Reads a JSON number through `toString()`, so no float arithmetic happens
/// (`118`, `200000.0`, `0.1`); a numeric string is also accepted. Writes a JSON
/// number, as the API contract documents. Exact up to about 15 significant
/// digits, the limit of a JSON number decoded as `double`.
final class DecimalConverter implements JsonConverter<Decimal, Object> {
  const DecimalConverter();

  @override
  Decimal fromJson(Object json) => decimalFromJson(json);

  @override
  Object toJson(Decimal object) => decimalToJson(object);
}

/// [DecimalConverter] for nullable fields.
final class NullableDecimalConverter
    implements JsonConverter<Decimal?, Object?> {
  const NullableDecimalConverter();

  @override
  Decimal? fromJson(Object? json) =>
      json == null ? null : decimalFromJson(json);

  @override
  Object? toJson(Decimal? object) =>
      object == null ? null : decimalToJson(object);
}

Decimal decimalFromJson(Object json) => switch (json) {
  final num n when n.isFinite => Decimal.parse(n.toString()),
  final String s when s.trim().isNotEmpty => Decimal.parse(s.trim()),
  _ => throw FormatException('Expected a decimal number', json),
};

num decimalToJson(Decimal value) => num.parse(value.toString());
