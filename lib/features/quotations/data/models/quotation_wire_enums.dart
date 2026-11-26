import 'package:heavens_architecture/features/quotations/domain/entities/quotation_kind.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase_kind.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_status.dart';
import 'package:json_annotation/json_annotation.dart';

/// Wire mapping for the quotation enums. The API sends PascalCase names
/// (`"DesignPermission"`); Dart members are lowerCamelCase. Keeping the
/// mapping here leaves the domain enums free of JSON annotations. A value this
/// app does not know reads as the enum's `unknown`, so it never crashes.

/// The PascalCase wire name of [value] (`designPermission` → `DesignPermission`).
String pascalWireName(Enum value) =>
    value.name[0].toUpperCase() + value.name.substring(1);

/// Reads [wire] into one of [values], or [unknown] when it matches none.
T enumFromWire<T extends Enum>(List<T> values, Object? wire, T unknown) {
  if (wire is! String) return unknown;
  for (final value in values) {
    if (value != unknown && pascalWireName(value) == wire) return value;
  }
  return unknown;
}

final class QuotationKindConverter
    implements JsonConverter<QuotationKind, Object?> {
  const QuotationKindConverter();

  @override
  QuotationKind fromJson(Object? json) =>
      enumFromWire(QuotationKind.values, json, QuotationKind.unknown);

  @override
  Object? toJson(QuotationKind object) => pascalWireName(object);
}

final class QuotationStatusConverter
    implements JsonConverter<QuotationStatus, Object?> {
  const QuotationStatusConverter();

  @override
  QuotationStatus fromJson(Object? json) =>
      enumFromWire(QuotationStatus.values, json, QuotationStatus.unknown);

  @override
  Object? toJson(QuotationStatus object) => pascalWireName(object);
}

final class QuotationPhaseKindConverter
    implements JsonConverter<QuotationPhaseKind, Object?> {
  const QuotationPhaseKindConverter();

  @override
  QuotationPhaseKind fromJson(Object? json) =>
      enumFromWire(QuotationPhaseKind.values, json, QuotationPhaseKind.unknown);

  @override
  Object? toJson(QuotationPhaseKind object) => pascalWireName(object);
}
