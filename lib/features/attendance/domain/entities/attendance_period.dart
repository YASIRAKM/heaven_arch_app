import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance_period.freezed.dart';

/// An inclusive range of calendar dates (date-only `DateTime.utc` values).
@freezed
abstract class AttendancePeriod with _$AttendancePeriod {
  const factory AttendancePeriod({
    required DateTime from,
    required DateTime to,
  }) = _AttendancePeriod;

  const AttendancePeriod._();

  /// A single day.
  factory AttendancePeriod.day(DateTime date) {
    final day = _dateOnly(date);
    return AttendancePeriod(from: day, to: day);
  }

  /// The seven-day week containing [date], starting on [weekStartsOn]
  /// (`DateTime.monday` .. `DateTime.sunday`), the business's configured
  /// week start (`GET /business` `weekStartsOn`).
  factory AttendancePeriod.weekContaining(DateTime date, int weekStartsOn) {
    if (weekStartsOn < DateTime.monday || weekStartsOn > DateTime.sunday) {
      throw ArgumentError.value(weekStartsOn, 'weekStartsOn');
    }
    final day = _dateOnly(date);
    final back = (day.weekday - weekStartsOn) % 7;
    // Day arithmetic on UTC values has no daylight-saving gaps.
    final start = day.subtract(Duration(days: back));
    return AttendancePeriod(
      from: start,
      to: start.add(const Duration(days: 6)),
    );
  }

  bool get isSingleDay => from == to;
}

DateTime _dateOnly(DateTime value) =>
    DateTime.utc(value.year, value.month, value.day);
