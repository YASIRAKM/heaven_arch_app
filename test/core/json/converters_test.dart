import 'dart:convert';

import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';

import 'wire_fixture.dart';

Decimal d(String s) => Decimal.parse(s);

void main() {
  group('DecimalConverter', () {
    const c = DecimalConverter();

    test('reads JSON numbers exactly', () {
      final cases = {
        118: '118',
        200000.0: '200000',
        0.1: '0.1',
        1234.5678: '1234.5678',
        -0.5: '-0.5',
        9999999999999.99: '9999999999999.99',
      };
      for (final MapEntry(:key, :value) in cases.entries) {
        expect(c.fromJson(key), d(value), reason: '$key');
      }
    });

    test('reads numbers decoded from JSON text', () {
      final decoded = jsonDecode('[118, 200000.0, 0.1]') as List<Object?>;
      expect(decoded.map((v) => c.fromJson(v!)), [
        d('118'),
        d('200000'),
        d('0.1'),
      ]);
    });

    test('reads numeric strings', () {
      expect(c.fromJson('12.50'), d('12.5'));
    });

    test('rejects other input', () {
      expect(() => c.fromJson(true), throwsFormatException);
      expect(() => c.fromJson(''), throwsFormatException);
      expect(() => c.fromJson(double.nan), throwsFormatException);
    });

    test('writes JSON numbers', () {
      expect(c.toJson(d('118')), 118);
      expect(c.toJson(d('0.1')), 0.1);
      expect(jsonEncode(c.toJson(d('1234.5678'))), '1234.5678');
    });

    test('nullable variant passes null through', () {
      const n = NullableDecimalConverter();
      expect(n.fromJson(null), isNull);
      expect(n.toJson(null), isNull);
      expect(n.fromJson(118), d('118'));
    });
  });

  group('DateOnlyConverter', () {
    const c = DateOnlyConverter();

    test('round-trips yyyy-MM-dd', () {
      expect(c.toJson(c.fromJson('2026-10-01')), '2026-10-01');
    });

    test('writes a local midnight without a day shift', () {
      expect(c.toJson(DateTime(2026, 11)), '2026-11-01');
    });

    test('nullable variant passes null through', () {
      const n = NullableDateOnlyConverter();
      expect(n.fromJson(null), isNull);
      expect(n.toJson(null), isNull);
    });
  });

  group('UtcDateTimeConverter', () {
    const c = UtcDateTimeConverter();

    test('reads Z timestamps with 7 fraction digits as UTC', () {
      final t = c.fromJson('2026-10-26T19:27:43.0329313Z');
      expect(t.isUtc, isTrue);
      expect((t.hour, t.minute, t.second), (19, 27, 43));
    });

    test('reads offsets as UTC', () {
      final t = c.fromJson('2026-10-27T00:57:43+05:30');
      expect(t, DateTime.utc(2026, 10, 26, 19, 27, 43));
    });

    test('treats a zoneless timestamp as UTC', () {
      expect(
        c.fromJson('2026-10-26T19:27:43'),
        DateTime.utc(2026, 10, 26, 19, 27, 43),
      );
    });

    test('writes ISO 8601 UTC', () {
      expect(
        c.toJson(DateTime.utc(2026, 10, 26, 19, 27, 43)),
        '2026-10-26T19:27:43.000Z',
      );
    });

    test('nullable variant passes null through', () {
      const n = NullableUtcDateTimeConverter();
      expect(n.fromJson(null), isNull);
      expect(n.toJson(null), isNull);
    });
  });

  group('generated model with the shared converters', () {
    const json = {
      'netAmount': 200000.0,
      'rate': null,
      'billDate': '2026-10-01',
      'dueDate': null,
      'createdAtUtc': '2026-10-26T19:27:43.0329313Z',
      'postedAtUtc': null,
    };

    test('reads camelCase wire JSON', () {
      final m = WireFixture.fromJson(json);
      expect(m.netAmount, d('200000'));
      expect(m.rate, isNull);
      expect(m.billDate, DateTime.utc(2026, 10));
      expect(m.createdAtUtc.isUtc, isTrue);
    });

    test('writes camelCase keys and keeps nulls', () {
      final out = WireFixture.fromJson(json).toJson();
      expect(out.keys, containsAll(json.keys));
      expect(out['rate'], isNull);
      expect(out.containsKey('postedAtUtc'), isTrue);
      expect(out['netAmount'], 200000);
      expect(out['billDate'], '2026-10-01');
    });
  });
}
