import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';

void main() {
  group('formatDate', () {
    test('uses dd MMM yyyy', () {
      expect(formatDate(DateTime.utc(2026, 10, 29)), '29 Oct 2026');
      expect(formatDate(DateTime.utc(2026, 10)), '01 Oct 2026');
    });

    test('keeps the calendar date of a date-only value in any zone', () {
      expect(formatDate(DateTime.utc(2026, 10, 31)), '31 Oct 2026');
      expect(formatDate(DateTime(2026, 10, 31)), '31 Oct 2026');
    });
  });

  group('formatDateTime', () {
    test('shows UTC timestamps in local time', () {
      final utc = DateTime.utc(2026, 10, 26, 19, 27);
      final local = utc.toLocal();
      final hour = local.hour % 12 == 0 ? 12 : local.hour % 12;
      final minute = local.minute.toString().padLeft(2, '0');
      final period = local.hour < 12 ? 'AM' : 'PM';
      expect(formatDateTime(utc), endsWith(', $hour:$minute $period'));
      expect(
        formatDateTime(utc),
        startsWith(local.day.toString().padLeft(2, '0')),
      );
    });
  });
}
