import 'package:decimal/decimal.dart';
import 'package:flutter/services.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_validators.dart';

/// Field rules mirrored from `MaterialBillRequestValidator` and
/// `CaptureDraftValidator` for fast feedback. The server still decides.
abstract final class BillEditorRules {
  static const billNumberMax = 60;
  static const categoryMax = 100;
  static const siteReferenceMax = 200;
  static const notesMax = 2000;
  static const itemNameMax = 300;
  static const unitMax = 20;
  static final roundingLimit = Decimal.fromInt(100);

  static const roundingMessage = 'Rounding must be between −100 and 100.';
  static const linesMessage = 'A bill needs at least one line.';

  static String? required(String? value) => (value?.trim() ?? '').isEmpty
      ? RecordFormValidators.requiredMessage
      : null;

  static String? maxLength(String? value, int max) =>
      (value?.trim().length ?? 0) > max ? 'Use at most $max characters.' : null;

  /// Zero or greater, optional (blank reads as zero).
  static String? nonNegative(String? value, {bool required = false}) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) {
      return required ? RecordFormValidators.requiredMessage : null;
    }
    final number = RecordFormValidators.parseNumber(text);
    if (number == null) return RecordFormValidators.numberMessage;
    return number < Decimal.zero
        ? RecordFormValidators.nonNegativeMessage
        : null;
  }

  static String? anyNumber(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return null;
    return RecordFormValidators.parseNumber(text) == null
        ? RecordFormValidators.numberMessage
        : null;
  }

  static String? rounding(String? value) {
    final error = anyNumber(value);
    if (error != null) return error;
    final number = parse(value);
    return number.abs() > roundingLimit ? roundingMessage : null;
  }

  /// Blank or unparsable text reads as zero, for the live preview.
  static Decimal parse(String? value) =>
      RecordFormValidators.parseNumber(value ?? '') ?? Decimal.zero;

  /// Digits and one point with up to [scale] decimals, and a leading minus
  /// sign only when [signed].
  static TextInputFormatter numberFormatter({
    required int scale,
    bool signed = false,
  }) {
    final pattern = RegExp(
      '^${signed ? '-?' : ''}\\d*(\\.\\d{0,$scale})?\$',
    );
    return TextInputFormatter.withFunction(
      (oldValue, newValue) =>
          pattern.hasMatch(newValue.text) ? newValue : oldValue,
    );
  }

  /// Matches a server `fields` key to an editor key, ignoring case and the
  /// `fields.` prefix the capture review request adds.
  static String normalizeKey(String key) {
    final lower = key.toLowerCase();
    return lower.startsWith('fields.') ? lower.substring(7) : lower;
  }
}
