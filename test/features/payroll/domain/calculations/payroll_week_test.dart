import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/payroll/domain/calculations/payroll_week.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';

/// Parity vectors produced on 2026-11-11 by running the C# `WeekBoundaries`
/// formula (copied verbatim from `HeavenArchitecture.Domain/Calculations/
/// Money.cs`) with `dotnet run` (.NET 10.0.402). Columns: date, week start
/// day, start, end.
const List<(String, PayrollWeekDay, String, String)> _vectors = [
  ('2023-02-06', PayrollWeekDay.monday, '2023-02-06', '2023-02-12'),
  ('2023-02-06', PayrollWeekDay.sunday, '2023-02-05', '2023-02-11'),
  ('2023-02-06', PayrollWeekDay.saturday, '2023-02-04', '2023-02-10'),
  ('2023-02-06', PayrollWeekDay.wednesday, '2023-02-01', '2023-02-07'),
  ('2023-02-09', PayrollWeekDay.monday, '2023-02-06', '2023-02-12'),
  ('2023-02-09', PayrollWeekDay.sunday, '2023-02-05', '2023-02-11'),
  ('2023-02-09', PayrollWeekDay.saturday, '2023-02-04', '2023-02-10'),
  ('2023-02-09', PayrollWeekDay.wednesday, '2023-02-08', '2023-02-14'),
  ('2023-02-12', PayrollWeekDay.monday, '2023-02-06', '2023-02-12'),
  ('2023-02-12', PayrollWeekDay.sunday, '2023-02-12', '2023-02-18'),
  ('2023-02-12', PayrollWeekDay.saturday, '2023-02-11', '2023-02-17'),
  ('2023-02-12', PayrollWeekDay.wednesday, '2023-02-08', '2023-02-14'),
  ('2026-11-11', PayrollWeekDay.monday, '2026-11-09', '2026-11-15'),
  ('2026-11-11', PayrollWeekDay.sunday, '2026-11-08', '2026-11-14'),
  ('2026-11-11', PayrollWeekDay.saturday, '2026-11-07', '2026-11-13'),
  ('2026-11-11', PayrollWeekDay.wednesday, '2026-11-11', '2026-11-17'),
  ('2026-01-01', PayrollWeekDay.monday, '2025-12-29', '2026-01-04'),
  ('2026-01-01', PayrollWeekDay.sunday, '2025-12-28', '2026-01-03'),
  ('2026-01-01', PayrollWeekDay.saturday, '2025-12-27', '2026-01-02'),
  ('2026-01-01', PayrollWeekDay.wednesday, '2025-12-31', '2026-01-06'),
  ('2024-02-29', PayrollWeekDay.monday, '2024-02-26', '2024-03-03'),
  ('2024-02-29', PayrollWeekDay.sunday, '2024-02-25', '2024-03-02'),
  ('2024-02-29', PayrollWeekDay.saturday, '2024-02-24', '2024-03-01'),
  ('2024-02-29', PayrollWeekDay.wednesday, '2024-02-28', '2024-03-05'),
  ('2026-03-01', PayrollWeekDay.monday, '2026-02-23', '2026-03-01'),
  ('2026-03-01', PayrollWeekDay.sunday, '2026-03-01', '2026-03-07'),
  ('2026-03-01', PayrollWeekDay.saturday, '2026-02-28', '2026-03-06'),
  ('2026-03-01', PayrollWeekDay.wednesday, '2026-02-25', '2026-03-03'),
];

void main() {
  for (final (date, startsOn, start, end) in _vectors) {
    test('$date with weeks from ${startsOn.name} is $start to $end', () {
      final weekStart = PayrollWeek.startOf(DateOnly.parse(date), startsOn);
      expect(DateOnly.format(weekStart!), start);
      expect(DateOnly.format(PayrollWeek.endOf(weekStart)), end);
    });
  }

  test('ignores the time of day of a local date', () {
    final start = PayrollWeek.startOf(
      DateTime(2026, 11, 11, 23, 59),
      PayrollWeekDay.monday,
    );
    expect(start, DateTime.utc(2026, 11, 9));
  });

  test('resolves no week for an unknown convention', () {
    expect(
      PayrollWeek.startOf(DateTime.utc(2026, 11, 11), PayrollWeekDay.unknown),
      isNull,
    );
  });
}
