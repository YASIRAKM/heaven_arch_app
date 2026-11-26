import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_validators.dart';

void main() {
  const name = TextFieldSpec(key: 'name', label: 'Client name', required: true);
  const email = TextFieldSpec(
    key: 'email',
    label: 'Email',
    kind: TextFieldKind.email,
  );
  const wage = NumberFieldSpec(key: 'dailyWage', label: 'Daily wage');
  const amount = NumberFieldSpec(
    key: 'amount',
    label: 'Amount',
    rule: NumberRule.positive,
    required: true,
  );
  const adjustment = NumberFieldSpec(
    key: 'adjustment',
    label: 'Adjustment',
    rule: NumberRule.any,
  );

  group('text', () {
    test('requires a value when required', () {
      expect(
        RecordFormValidators.text(name, '  '),
        RecordFormValidators.requiredMessage,
      );
    });

    test('accepts an empty optional field', () {
      expect(RecordFormValidators.text(email, ''), isNull);
    });

    test('rejects a malformed email with the prototype message', () {
      expect(
        RecordFormValidators.text(email, 'aarav@northstar'),
        RecordFormValidators.emailMessage,
      );
    });

    test('accepts a well formed email', () {
      expect(RecordFormValidators.text(email, 'aarav@northstar.in'), isNull);
    });
  });

  group('number', () {
    test('rejects a negative wage', () {
      expect(
        RecordFormValidators.number(wage, '-1'),
        RecordFormValidators.nonNegativeMessage,
      );
    });

    test('accepts a zero rate', () {
      expect(RecordFormValidators.number(wage, '0'), isNull);
    });

    test('rejects a zero amount under the positive rule', () {
      expect(
        RecordFormValidators.number(amount, '0.00'),
        RecordFormValidators.positiveMessage,
      );
    });

    test('requires a required amount', () {
      expect(
        RecordFormValidators.number(amount, ''),
        RecordFormValidators.requiredMessage,
      );
    });

    test('allows negatives under the any rule', () {
      expect(RecordFormValidators.number(adjustment, '-12.5'), isNull);
    });

    test('rejects text that is not a number', () {
      expect(
        RecordFormValidators.number(wage, '.'),
        RecordFormValidators.numberMessage,
      );
    });

    test('parses without float error', () {
      expect(RecordFormValidators.parseNumber('0.1'), Decimal.parse('0.1'));
    });
  });

  group('number input pattern', () {
    test('limits money to two decimals', () {
      final pattern = RecordFormValidators.numberInputPattern(wage);
      expect(pattern.hasMatch('12.34'), isTrue);
      expect(pattern.hasMatch('12.345'), isFalse);
    });

    test('allows four decimals for a rate', () {
      const rate = NumberFieldSpec(
        key: 'rate',
        label: 'Rate',
        scale: NumberFieldSpec.rateScale,
      );
      expect(
        RecordFormValidators.numberInputPattern(rate).hasMatch('138.7500'),
        isTrue,
      );
    });

    test('allows a minus sign only under the any rule', () {
      expect(
        RecordFormValidators.numberInputPattern(wage).hasMatch('-1'),
        isFalse,
      );
      expect(
        RecordFormValidators.numberInputPattern(adjustment).hasMatch('-1'),
        isTrue,
      );
    });
  });

  test('presence requires a pick when required', () {
    final date = DateFieldSpec(key: 'date', label: 'Date', required: true);
    expect(
      RecordFormValidators.presence(date, null),
      RecordFormValidators.requiredMessage,
    );
    expect(RecordFormValidators.presence(date, DateTime.utc(2026)), isNull);
  });
}
