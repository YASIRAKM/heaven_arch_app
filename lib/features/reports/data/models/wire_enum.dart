/// PascalCase wire values for the report enums.
///
/// The API sends enums as PascalCase strings (`"ClientAdvance"`). Domain enums
/// cannot carry `json_annotation`, so models keep the wire string and map it
/// here. An unrecognised value becomes the enum's `unknown` member instead of
/// failing the whole report.
abstract final class WireEnum {
  /// The enum member whose wire name is [raw], or [unknown].
  ///
  /// [aliases] covers members whose Dart name cannot match the wire name,
  /// such as `returned` for `"Return"` (`return` is a Dart keyword).
  static T parse<T extends Enum>(
    List<T> values,
    String? raw,
    T unknown, {
    Map<String, T> aliases = const {},
  }) {
    if (raw == null) return unknown;
    final alias = aliases[raw];
    if (alias != null) return alias;
    for (final value in values) {
      if (value != unknown && wireName(value) == raw) return value;
    }
    return unknown;
  }

  /// The PascalCase wire name of [value] (`projectStatement` →
  /// `ProjectStatement`).
  static String wireName(Enum value, {Map<Enum, String> aliases = const {}}) {
    final alias = aliases[value];
    if (alias != null) return alias;
    final name = value.name;
    return name.isEmpty ? name : name[0].toUpperCase() + name.substring(1);
  }
}
