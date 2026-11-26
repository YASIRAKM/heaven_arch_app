import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';

/// JSON reading helpers for the equipment models. A missing or mistyped field
/// throws [ServerException], which `guard()` maps to a failure.
abstract final class EquipmentWire {
  static const _malformed = 'Unexpected response from the server.';

  /// The API's PascalCase name for a Dart enum member (`driverBata` →
  /// `DriverBata`).
  static String enumToWire(Enum value) =>
      value.name[0].toUpperCase() + value.name.substring(1);

  /// Reads a PascalCase enum, falling back to [unknown] for a value this app
  /// does not know yet.
  static T enumFromWire<T extends Enum>(
    Object? json,
    List<T> values,
    T unknown,
  ) {
    if (json is! String) return unknown;
    for (final value in values) {
      if (value != unknown && enumToWire(value) == json) return value;
    }
    return unknown;
  }

  static String string(Json json, String key) {
    final value = json[key];
    if (value is String) return value;
    throw const ServerException(_malformed);
  }

  static String? optionalString(Json json, String key) {
    final value = json[key];
    if (value == null) return null;
    if (value is String) return value;
    throw const ServerException(_malformed);
  }

  static int integer(Json json, String key) {
    final value = json[key];
    if (value is num && value == value.truncate()) return value.toInt();
    throw const ServerException(_malformed);
  }

  static Decimal decimal(Json json, String key) => _parse(
    () => const DecimalConverter().fromJson((json[key] as Object?) ?? ''),
  );

  static DateTime dateOnly(Json json, String key) =>
      _parse(() => const DateOnlyConverter().fromJson(string(json, key)));

  static DateTime utc(Json json, String key) =>
      _parse(() => const UtcDateTimeConverter().fromJson(string(json, key)));

  static List<Json> objects(Json json, String key) {
    final value = json[key];
    if (value is! List) throw const ServerException(_malformed);
    return [
      for (final item in value)
        if (item is Json) item else throw const ServerException(_malformed),
    ];
  }

  static T _parse<T>(T Function() read) {
    try {
      return read();
    } on FormatException {
      throw const ServerException(_malformed);
    }
  }
}
