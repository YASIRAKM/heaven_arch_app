import 'package:heavens_architecture/features/people/domain/entities/wage_type.dart';

/// `WageType` on the wire is a PascalCase string (`"Daily"`, `"Monthly"`).
/// An unrecognised value maps to [WageType.unknown] instead of failing.
WageType wageTypeFromWire(String? value) => switch (value) {
  'Daily' => WageType.daily,
  'Monthly' => WageType.monthly,
  _ => WageType.unknown,
};

/// Throws [ArgumentError] for [WageType.unknown], which validation blocks
/// before any request is built.
String wageTypeToWire(WageType value) => switch (value) {
  WageType.daily => 'Daily',
  WageType.monthly => 'Monthly',
  WageType.unknown => throw ArgumentError.value(
    value,
    'value',
    'An unknown wage type cannot be sent',
  ),
};
