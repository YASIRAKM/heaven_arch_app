import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:intl/intl.dart';

Decimal d(String s) => Decimal.parse(s);

void main() {
  group('formatMoney', () {
    test('groups in lakh and crore with paise', () {
      expect(formatMoney(d('212700')), '₹2,12,700.00');
      expect(formatMoney(d('18400000.5')), '₹1,84,00,000.50');
      expect(formatMoney(d('138.75')), '₹138.75');
      expect(formatMoney(d('0')), '₹0.00');
    });

    test('rounds half away from zero like Money.Round', () {
      expect(formatMoney(d('2.345')), '₹2.35');
      expect(formatMoney(d('-2.345')), '−₹2.35');
      expect(formatMoney(d('2.344')), '₹2.34');
      expect(formatMoney(d('0.005')), '₹0.01');
    });

    test('uses the minus sign before the rupee sign', () {
      expect(formatMoney(d('-14000'), omitZeroPaise: true), '−₹14,000');
    });

    test('omitZeroPaise keeps real paise', () {
      expect(formatMoney(d('760'), omitZeroPaise: true), '₹760');
      expect(formatMoney(d('138.75'), omitZeroPaise: true), '₹138.75');
    });

    test('signed adds plus to positives only', () {
      expect(formatMoney(d('100'), signed: true), '+₹100.00');
      expect(formatMoney(d('-100'), signed: true), '−₹100.00');
      expect(formatMoney(d('0'), signed: true), '₹0.00');
      expect(formatMoney(d('-0.001'), signed: true), '₹0.00');
    });

    test('grouping matches intl en_IN currency', () {
      final intl = NumberFormat.currency(locale: 'en_IN', symbol: '₹');
      for (final v in [
        '1',
        '999',
        '1000',
        '99999.99',
        '100000',
        '12345678.9',
      ]) {
        expect(
          formatMoney(d(v)),
          intl.format(double.parse(v)),
          reason: v,
        );
      }
    });

    test('handles amounts beyond a 64-bit int', () {
      expect(
        formatMoney(d('123456789012345678901')),
        '₹12,34,56,78,90,12,34,56,78,901.00',
      );
    });
  });

  group('formatMoneyCompact', () {
    test('matches the prototype forms', () {
      expect(formatMoneyCompact(d('18400000')), '₹1.84Cr');
      expect(formatMoneyCompact(d('48200000')), '₹4.82Cr');
      expect(formatMoneyCompact(d('2540000')), '₹25.4L');
      expect(formatMoneyCompact(d('640000')), '₹6.40L');
      expect(formatMoneyCompact(d('218000')), '₹2.18L');
      expect(formatMoneyCompact(d('4800000')), '₹48.0L');
      expect(formatMoneyCompact(d('-14000')), '−₹14,000');
      expect(formatMoneyCompact(d('138.75')), '₹138.75');
    });

    test('signed deltas', () {
      expect(formatMoneyCompact(d('640000'), signed: true), '+₹6.40L');
      expect(formatMoneyCompact(d('-1740000'), signed: true), '−₹17.4L');
    });

    test('carries into the next unit after rounding', () {
      expect(formatMoneyCompact(d('9996000')), '₹1.00Cr');
      expect(formatMoneyCompact(d('999600')), '₹10.0L');
      expect(formatMoneyCompact(d('99999.996')), '₹1.00L');
    });

    test('large crores are whole and grouped', () {
      expect(formatMoneyCompact(d('12345600000')), '₹1,235Cr');
    });

    test('three significant figures round half away from zero', () {
      expect(formatMoneyCompact(d('218500')), '₹2.19L');
      expect(formatMoneyCompact(d('-218500')), '−₹2.19L');
    });
  });
}
