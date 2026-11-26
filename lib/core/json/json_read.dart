import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';

/// Typed reads from a decoded JSON object, for models whose shape is read by
/// hand instead of generated (projects, advances).
///
/// A missing or wrongly typed field throws [ServerException], so `guard()`
/// reports a malformed response instead of an unexpected crash.
/// Enums are PascalCase strings on the wire (`"OnHold"`); [readEnum] maps
/// them by name and falls back to the enum's `unknown` value.
extension JsonRead on Json {
  static const _malformed = 'Unexpected response from the server.';

  Never _fail() => throw const ServerException(_malformed);

  String str(String key) {
    final value = this[key];
    return value is String ? value : _fail();
  }

  String? strOrNull(String key) {
    final value = this[key];
    if (value == null) return null;
    return value is String ? value : _fail();
  }

  bool boolean(String key) {
    final value = this[key];
    return value is bool ? value : _fail();
  }

  int integer(String key) {
    final value = this[key];
    if (value is int) return value;
    if (value is num && value == value.truncate()) return value.toInt();
    return _fail();
  }

  int? integerOrNull(String key) => this[key] == null ? null : integer(key);

  Decimal decimal(String key) {
    final Object? value = this[key];
    if (value == null) return _fail();
    try {
      return decimalFromJson(value);
    } on FormatException {
      return _fail();
    }
  }

  DateTime date(String key) {
    try {
      return DateOnly.parse(str(key));
    } on FormatException {
      return _fail();
    }
  }

  DateTime? dateOrNull(String key) => this[key] == null ? null : date(key);

  DateTime utc(String key) {
    try {
      return utcFromJson(str(key));
    } on FormatException {
      return _fail();
    }
  }

  DateTime? utcOrNull(String key) => this[key] == null ? null : utc(key);

  Json object(String key) {
    final value = this[key];
    return value is Map<String, dynamic> ? value : _fail();
  }

  List<Json> objects(String key) {
    final value = this[key];
    if (value is! List) return _fail();
    return [
      for (final item in value)
        if (item is Map<String, dynamic>) item else _fail(),
    ];
  }

  List<String> strings(String key) {
    final value = this[key];
    if (value is! List) return _fail();
    return [
      for (final item in value)
        if (item is String) item else _fail(),
    ];
  }

  T readEnum<T extends Enum>(String key, List<T> values, T unknown) =>
      enumFromWire(values, this[key], unknown);
}

/// The enum member whose PascalCase name equals [wire], else [unknown].
T enumFromWire<T extends Enum>(List<T> values, Object? wire, T unknown) {
  if (wire is! String) return unknown;
  for (final value in values) {
    if (value != unknown && enumToWire(value) == wire) return value;
  }
  return unknown;
}

/// `onHold` → `OnHold`, the API's enum spelling.
String enumToWire(Enum value) =>
    value.name[0].toUpperCase() + value.name.substring(1);

/// `yyyy-MM-dd` for a date-only value.
String? dateToJson(DateTime? value) =>
    value == null ? null : DateOnly.format(value);

/// A decimal as a JSON number, as the contract documents.
Object? decimalToJsonOrNull(Decimal? value) =>
    value == null ? null : decimalToJson(value);

/// Unwraps `{ data: [ ... ] }` (an unpaged list).
List<T> unwrapList<T>(Object? body, T Function(Json json) parse) {
  if (body is! Map || body['data'] is! List) {
    throw const ServerException('Unexpected response from the server.');
  }
  return [
    for (final item in body['data'] as List)
      if (item is Map<String, dynamic>)
        parse(item)
      else
        throw const ServerException('Unexpected response from the server.'),
  ];
}
