import 'package:decimal/decimal.dart';
import 'package:intl/intl.dart';

/// Indian rupee display, exact on [Decimal].
///
/// Rounding is to 2 places, half away from zero, like the API's
/// `Money.Round`. The rupee part is grouped by intl's `en_IN` pattern on an
/// integer, so no `double` ever holds the amount. Negative amounts use the
/// minus sign U+2212 before the rupee sign (`−₹14,000`), as the prototype does.

const _rupee = '₹';
const _minus = '−';
final _lakh = Decimal.fromInt(100000);
final _crore = Decimal.fromInt(10000000);
final _hundred = Decimal.fromInt(100);
final _ten = Decimal.fromInt(10);

/// Full amount: `₹2,12,700.00`, `−₹14,000.50`.
///
/// [omitZeroPaise] drops `.00` (`₹14,000`) but keeps real paise (`₹138.75`).
/// [signed] prefixes `+` to positive amounts, for ledger-style deltas.
String formatMoney(
  Decimal amount, {
  bool signed = false,
  bool omitZeroPaise = false,
}) {
  final rounded = amount.abs().round(scale: 2);
  final rupees = rounded.toBigInt();
  final paise = (rounded - Decimal.fromBigInt(rupees)).shift(2).toBigInt();
  final paiseText = omitZeroPaise && paise == BigInt.zero
      ? ''
      : '.${paise.toString().padLeft(2, '0')}';
  return '${_sign(amount, rounded, signed)}$_rupee${_group(rupees)}$paiseText';
}

/// Short amount for metrics and dense tables: three significant figures in
/// lakh (`₹25.4L`, `₹6.40L`) or crore (`₹1.84Cr`), and the full amount
/// without zero paise below one lakh (`₹14,000`, `₹138.75`).
String formatMoneyCompact(Decimal amount, {bool signed = false}) {
  final abs = amount.abs();
  if (abs.round(scale: 2) < _lakh) {
    return formatMoney(amount, signed: signed, omitZeroPaise: true);
  }
  var unit = abs >= _crore ? _crore : _lakh;
  var text = _compactUnits(abs, unit);
  // Rounding can carry into the next unit: ₹99.96L reads ₹1.00Cr.
  if (unit == _lakh && text.value >= _hundred) {
    unit = _crore;
    text = _compactUnits(abs, unit);
  }
  final suffix = unit == _crore ? 'Cr' : 'L';
  return '${_sign(amount, text.value, signed)}$_rupee${text.text}$suffix';
}

({Decimal value, String text}) _compactUnits(Decimal abs, Decimal unit) {
  final units = (abs / unit).toDecimal(scaleOnInfinitePrecision: 12);
  var places = _placesFor(units);
  var value = units.round(scale: places);
  // 9.996 rounds to 10.00; show it as 10.0, keeping three figures.
  final settled = _placesFor(value);
  if (settled != places) {
    places = settled;
    value = units.round(scale: places);
  }
  final text = places == 0
      ? _group(value.toBigInt())
      : value.toStringAsFixed(places);
  return (value: value, text: text);
}

int _placesFor(Decimal units) => units < _ten
    ? 2
    : units < _hundred
    ? 1
    : 0;

String _sign(Decimal amount, Decimal shownMagnitude, bool signed) {
  if (shownMagnitude == Decimal.zero) return '';
  if (amount < Decimal.zero) return _minus;
  return signed ? '+' : '';
}

final _indianGrouping = NumberFormat.decimalPattern('en_IN');

String _group(BigInt rupees) => rupees.isValidInt
    ? _indianGrouping.format(rupees.toInt())
    : _groupManually(rupees.toString());

/// Same `en_IN` grouping for amounts beyond a 64-bit int (never expected).
String _groupManually(String digits) {
  if (digits.length <= 3) return digits;
  final head = digits.substring(0, digits.length - 3);
  final tail = digits.substring(digits.length - 3);
  final groups = <String>[];
  for (var end = head.length; end > 0; end -= 2) {
    groups.insert(0, head.substring(end - 2 < 0 ? 0 : end - 2, end));
  }
  return '${groups.join(',')},$tail';
}
