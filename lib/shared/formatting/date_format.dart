import 'package:intl/intl.dart';

/// Date display used across WorkLedger screens (`29 Oct 2026`).

final _date = DateFormat('dd MMM yyyy', 'en_US');
final _dateTime = DateFormat('dd MMM yyyy, h:mm a', 'en_US');

/// Formats a calendar date from the value's own fields. Use for `DateOnly`
/// values, which must never pass through a time-zone conversion.
String formatDate(DateTime date) => _date.format(
  DateTime(date.year, date.month, date.day),
);

/// Formats a `*Utc` timestamp in the device's local time
/// (`26 Oct 2026, 7:27 PM`).
String formatDateTime(DateTime utc) => _dateTime.format(utc.toLocal());
