/// Wire helpers for `DateOnly` values (`yyyy-MM-dd`, no time zone).
///
/// A date-only value is held as `DateTime.utc(y, m, d)`. Formatting reads the
/// value's own year, month and day and never converts zones, so a local
/// midnight from a date picker cannot shift by a day.
abstract final class DateOnly {
  static final _pattern = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$');

  /// Parses a strict `yyyy-MM-dd` string. Throws [FormatException] for any
  /// other shape or an impossible date such as `2026-02-30`.
  static DateTime parse(String value) {
    final match = _pattern.firstMatch(value);
    if (match == null) {
      throw FormatException('Expected a yyyy-MM-dd date', value);
    }
    final year = int.parse(match.group(1)!);
    final month = int.parse(match.group(2)!);
    final day = int.parse(match.group(3)!);
    final date = DateTime.utc(year, month, day);
    if (date.year != year || date.month != month || date.day != day) {
      throw FormatException('Not a calendar date', value);
    }
    return date;
  }

  /// Formats as `yyyy-MM-dd` from the value's own fields.
  static String format(DateTime value) {
    final y = value.year.toString().padLeft(4, '0');
    final m = value.month.toString().padLeft(2, '0');
    final d = value.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  /// Drops the time part, keeping the calendar date the value shows.
  static DateTime from(DateTime value) =>
      DateTime.utc(value.year, value.month, value.day);
}
