import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';

/// Client checks from the prototype's `RecordDialog.submit`. They give fast
/// feedback only; the server's validation decides.
abstract final class RecordFormValidators {
  static const requiredMessage = 'This field is required.';
  static const emailMessage = 'Enter a valid email address.';
  static const nonNegativeMessage = 'Enter zero or a positive amount.';
  static const positiveMessage = 'Enter an amount greater than zero.';
  static const numberMessage = 'Enter a number.';

  // The prototype's pattern: something@something.something, no spaces.
  static final _email = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  static String? text(TextFieldSpec spec, String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return spec.required ? requiredMessage : null;
    if (spec.kind == TextFieldKind.email && !_email.hasMatch(text)) {
      return emailMessage;
    }
    return null;
  }

  static String? textArea(TextAreaFieldSpec spec, String? value) =>
      spec.required && (value?.trim() ?? '').isEmpty ? requiredMessage : null;

  static String? number(NumberFieldSpec spec, String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return spec.required ? requiredMessage : null;
    final number = parseNumber(text);
    if (number == null) return numberMessage;
    return switch (spec.rule) {
      NumberRule.any => null,
      NumberRule.nonNegative =>
        number < Decimal.zero ? nonNegativeMessage : null,
      NumberRule.positive => number <= Decimal.zero ? positiveMessage : null,
    };
  }

  /// For dates and selects, where the only client check is presence.
  static String? presence(RecordFieldSpec<Object?> spec, Object? value) =>
      spec.required && value == null ? requiredMessage : null;

  /// Parses typed text without going through `double`, so no float error.
  static Decimal? parseNumber(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty || trimmed == '-' || trimmed == '.') return null;
    return Decimal.tryParse(trimmed);
  }

  /// The input pattern for a number field: digits, one point and at most
  /// `scale` decimals, with a leading minus only when negatives are allowed.
  static RegExp numberInputPattern(NumberFieldSpec spec) {
    final sign = spec.rule == NumberRule.any ? '-?' : '';
    final decimals = spec.scale > 0
        ? r'(\.\d{0,'
              '${spec.scale}'
              '})?'
        : '';
    return RegExp('^$sign\\d*$decimals\$');
  }
}
