import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';

const _malformed = 'Unexpected response from the server.';

/// Typed reads from a decoded settlement JSON object. A missing or wrongly
/// typed field throws [ServerException], so `guard()` reports a malformed
/// response instead of an unexpected crash.
extension SettlementJsonRead on Json {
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

  int integer(String key) {
    final value = this[key];
    if (value is int) return value;
    if (value is num && value == value.truncate()) return value.toInt();
    return _fail();
  }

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

  DateTime? utcOrNull(String key) {
    final value = strOrNull(key);
    if (value == null) return null;
    try {
      return utcFromJson(value);
    } on FormatException {
      return _fail();
    }
  }

  List<Json> objects(String key) {
    final value = this[key];
    if (value is! List) return _fail();
    return [
      for (final item in value)
        if (item is Map<String, dynamic>) item else _fail(),
    ];
  }

  T readEnum<T extends Enum>(String key, List<T> values, T unknown) {
    final wire = this[key];
    if (wire is! String) return unknown;
    for (final value in values) {
      if (value != unknown && settlementEnumToWire(value) == wire) return value;
    }
    return unknown;
  }
}

/// `finalized` → `Finalized`, the API's enum spelling.
String settlementEnumToWire(Enum value) =>
    value.name[0].toUpperCase() + value.name.substring(1);

/// Unwraps `{ data: [ ... ] }` (an unpaged list).
List<T> unwrapSettlementList<T>(Object? body, T Function(Json json) parse) {
  if (body is! Map || body['data'] is! List) {
    throw const ServerException(_malformed);
  }
  return [
    for (final item in body['data'] as List)
      if (item is Map<String, dynamic>)
        parse(item)
      else
        throw const ServerException(_malformed),
  ];
}
