import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';

/// Preview of the API's `WeekBoundaries` (`Domain/Calculations/Money.cs`),
/// used only to show resolved inclusive weeks before generating. The server
/// resolves the week again from the date sent, and its run is what is shown
/// afterwards.
abstract final class PayrollWeek {
  /// The first day of the week containing [date], as a date-only UTC value,
  /// or null when [startsOn] is [PayrollWeekDay.unknown].
  static DateTime? startOf(DateTime date, PayrollWeekDay startsOn) {
    if (startsOn == PayrollWeekDay.unknown) return null;
    final day = DateTime.utc(date.year, date.month, date.day);
    // C# DayOfWeek counts Sunday as 0; Dart's weekday counts it as 7.
    final dayOfWeek = day.weekday % 7;
    final diff = (dayOfWeek - startsOn.index + 7) % 7;
    return DateTime.utc(day.year, day.month, day.day - diff);
  }

  /// The last day of the week that starts on [weekStart], inclusive.
  static DateTime endOf(DateTime weekStart) =>
      DateTime.utc(weekStart.year, weekStart.month, weekStart.day + 6);
}
