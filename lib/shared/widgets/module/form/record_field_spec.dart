import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

/// One field of a record form, typed by the value it produces: [String] for
/// text, [Decimal] for numbers, a date-only [DateTime] for dates and the
/// option type for selects (React `FormFieldDef`).
///
/// Specs hold data only, never callbacks, so a list of mixed specs can be
/// typed `List<RecordFieldSpec<Object?>>` safely.
@immutable
sealed class RecordFieldSpec<V> {
  const RecordFieldSpec({
    required this.key,
    required this.label,
    this.required = false,
    this.placeholder,
    this.helperText,
    this.readOnly = false,
    this.fullWidth = false,
  });

  /// The API field name. Server validation errors for this key, compared
  /// ignoring case, are shown on this field.
  final String key;
  final String label;
  final bool required;
  final String? placeholder;

  /// States units, currency, optionality or why a field is locked.
  final String? helperText;

  /// Inherited context, such as the client owner of a project-launched form.
  final bool readOnly;

  /// Spans both columns of the form grid on wider screens.
  final bool fullWidth;
}

/// Which keyboard, autofill and format check a text field uses.
enum TextFieldKind { plain, name, email, phone }

final class TextFieldSpec extends RecordFieldSpec<String> {
  const TextFieldSpec({
    required super.key,
    required super.label,
    super.required,
    super.placeholder,
    super.helperText,
    super.readOnly,
    super.fullWidth,
    this.kind = TextFieldKind.plain,
    this.maxLength,
  });

  final TextFieldKind kind;

  /// The server's limit, when the module plan has confirmed one.
  final int? maxLength;
}

final class TextAreaFieldSpec extends RecordFieldSpec<String> {
  const TextAreaFieldSpec({
    required super.key,
    required super.label,
    super.required,
    super.placeholder,
    super.helperText,
    super.readOnly,
    this.maxLength,
  }) : super(fullWidth: true);

  final int? maxLength;
}

/// Which numbers a field accepts. React rejects negatives on every number
/// field and requires amounts above zero; here each field states its rule.
enum NumberRule {
  /// Any number, including negatives.
  any,

  /// Zero or more. A ₹0.00 rate is valid (UX §6).
  nonNegative,

  /// More than zero, such as a ledger or receipt amount.
  positive,
}

final class NumberFieldSpec extends RecordFieldSpec<Decimal> {
  const NumberFieldSpec({
    required super.key,
    required super.label,
    super.required,
    super.placeholder,
    super.helperText,
    super.readOnly,
    super.fullWidth,
    this.unit,
    this.rule = NumberRule.nonNegative,
    this.scale = moneyScale,
  });

  /// API decimal places (`endpoints.md`): money 2, quantity 3, rate 4.
  static const moneyScale = 2;
  static const quantityScale = 3;
  static const rateScale = 4;

  /// Shown after the input, such as `₹`, `sq ft` or `₹ / day`.
  final String? unit;
  final NumberRule rule;

  /// The most decimal places the input accepts.
  final int scale;
}

/// A calendar date with no time zone (`DateOnly` on the wire).
final class DateFieldSpec extends RecordFieldSpec<DateTime> {
  DateFieldSpec({
    required super.key,
    required super.label,
    super.required,
    super.placeholder,
    super.helperText,
    super.readOnly,
    super.fullWidth,
    DateTime? firstDate,
    DateTime? lastDate,
  }) : firstDate = firstDate ?? DateTime.utc(2000),
       lastDate = lastDate ?? DateTime.utc(2100, 12, 31);

  final DateTime firstDate;
  final DateTime lastDate;
}

final class SelectFieldSpec<T> extends RecordFieldSpec<T> {
  const SelectFieldSpec({
    required super.key,
    required super.label,
    required this.options,
    super.required,
    super.placeholder,
    super.helperText,
    super.readOnly,
    super.fullWidth,
  });

  final List<ModuleOption<T>> options;
}
