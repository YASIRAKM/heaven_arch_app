import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';

void main() {
  group('DateOnly', () {
    test('parses yyyy-MM-dd as UTC midnight', () {
      final d = DateOnly.parse('2026-10-01');
      expect(d, DateTime.utc(2026, 10));
      expect(d.isUtc, isTrue);
    });

    test('rejects other shapes', () {
      for (final bad in [
        '2026-1-01',
        '2026-10-01T00:00:00Z',
        '01/10/2026',
        '',
      ]) {
        expect(() => DateOnly.parse(bad), throwsFormatException, reason: bad);
      }
    });

    test('rejects impossible dates', () {
      expect(() => DateOnly.parse('2026-02-30'), throwsFormatException);
    });

    test('formats from the value own fields with no zone shift', () {
      expect(DateOnly.format(DateTime(2026, 10, 31)), '2026-10-31');
      expect(DateOnly.format(DateTime(2026, 10, 31, 23, 59)), '2026-10-31');
      expect(DateOnly.format(DateTime.utc(2026, 1, 2)), '2026-01-02');
    });

    test('from drops the time', () {
      expect(DateOnly.from(DateTime(2026, 3, 4, 22)), DateTime.utc(2026, 3, 4));
    });
  });
}
