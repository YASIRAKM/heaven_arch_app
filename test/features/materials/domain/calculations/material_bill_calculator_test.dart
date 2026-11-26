import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/materials/domain/calculations/material_bill_calculator.dart';
import 'package:heavens_architecture/features/materials/domain/entities/bill_line_input.dart';
import 'package:heavens_architecture/features/materials/domain/entities/return_line_input.dart';

// Parity vectors from the C# unit tests in `QuotationAndBillTests.cs`
// (`../HeavenArchitecture/tests/HeavenArchitecture.UnitTests/`).

Decimal _d(String value) => Decimal.parse(value);

BillLineInput _line(String qty, String rate, {bool isReturn = false}) =>
    BillLineInput(
      itemName: 'item',
      quantity: _d(qty),
      unit: 'NOS',
      rate: _d(rate),
      isReturn: isReturn,
    );

void main() {
  test('cement bill: 24,923.68 gross + 115.01 loading = 25,038.69', () {
    final totals = MaterialBillCalculator.preview(
      lines: [_line('1', '24923.68')],
      freight: Decimal.zero,
      loading: _d('115.01'),
      otherCharges: Decimal.zero,
      otherAdjustment: Decimal.zero,
      rounding: Decimal.zero,
    );

    expect(totals.grossAmount, _d('24923.68'));
    expect(totals.loading, _d('115.01'));
    expect(totals.netAmount, _d('25038.69'));
  });

  test('painting bill subtracts return lines', () {
    final totals = MaterialBillCalculator.preview(
      lines: [
        _line('5', '18000'),
        _line('5', '2089'),
        _line('1', '2640', isReturn: true),
      ],
      freight: Decimal.zero,
      loading: Decimal.zero,
      otherCharges: Decimal.zero,
      otherAdjustment: Decimal.zero,
      rounding: Decimal.zero,
    );

    expect(totals.grossAmount, _d('100445'));
    expect(totals.returnTotal, _d('2640'));
    expect(totals.netAmount, _d('97805'));
  });

  test('wiring bill rounds 5,398.50 to 5,398 with a zero-rate line', () {
    final totals = MaterialBillCalculator.preview(
      lines: [_line('2', '2450'), _line('10', '49.85'), _line('1', '0')],
      freight: Decimal.zero,
      loading: Decimal.zero,
      otherCharges: Decimal.zero,
      otherAdjustment: Decimal.zero,
      rounding: _d('-0.50'),
    );

    expect(totals.grossAmount, _d('5398.50'));
    expect(totals.rounding, _d('-0.50'));
    expect(totals.netAmount, _d('5398.00'));
    expect(totals.lineAmounts.last, Decimal.zero);
  });

  test('fractional quantity and rate are fixed point', () {
    expect(
      MaterialBillCalculator.lineAmount(_d('12.345'), _d('87.6543')),
      _d('1082.09'),
    );
  });

  test('money rounds half away from zero, like Money.Round', () {
    expect(MaterialBillCalculator.roundMoney(_d('0.125')), _d('0.13'));
    expect(MaterialBillCalculator.roundMoney(_d('-0.125')), _d('-0.13'));
  });

  group('returnAmount (MaterialBillService.AddReturnAsync)', () {
    ReturnLineInput ret(String qty, String rate) => ReturnLineInput(
      itemName: 'item',
      quantity: _d(qty),
      unit: 'NOS',
      rate: _d(rate),
    );

    test('sums each line rounded to money, then rounds the total', () {
      // 1.005 x 1 = 1.005 -> 1.01 per line; two lines -> 2.02.
      expect(
        MaterialBillCalculator.returnAmount([
          ret('1.005', '1'),
          ret('1.005', '1'),
        ]),
        _d('2.02'),
      );
    });

    test('a zero-rate line adds nothing', () {
      expect(
        MaterialBillCalculator.returnAmount([ret('1', '2450'), ret('3', '0')]),
        _d('2450'),
      );
    });

    test('no lines is zero', () {
      expect(MaterialBillCalculator.returnAmount(const []), Decimal.zero);
    });
  });
}
