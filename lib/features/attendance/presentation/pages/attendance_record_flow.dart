import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/attendance/presentation/pages/attendance_form_dialog.dart';
import 'package:heavens_architecture/features/attendance/presentation/pages/attendance_navigation.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_save_outcome.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// "Record attendance" from any attendance screen: opens the form for
/// [date], then reports the saved row, or opens the row that already exists
/// for that employee and date (UX 4.4 duplicate rule) with the way back.
Future<void> recordAttendanceFlow(
  BuildContext context,
  WidgetRef ref, {
  required DateTime date,
  required ReturnContext back,
  String? employeeId,
}) async {
  final outcome = await showAttendanceFormDialog(
    context,
    ref,
    date: date,
    employeeId: employeeId,
  );
  if (!context.mounted) return;
  switch (outcome) {
    case AttendanceSaved(:final record):
      context.showSnackBar(
        'Attendance saved for ${record.employeeName} on '
        '${formatDate(record.workDate)}.',
      );
    case AttendanceAlreadyRecorded(:final existingId, :final message):
      context
        ..showSnackBar('$message Opened the existing record.')
        ..go(AttendanceNavigation.record(existingId, back: back));
    case null:
      break;
  }
}

/// Asks for an attendance date, starting from [current].
Future<DateTime?> pickAttendanceDate(
  BuildContext context,
  DateTime current,
) async {
  final picked = await showDatePicker(
    context: context,
    initialDate: DateTime(current.year, current.month, current.day),
    firstDate: DateTime(2000),
    lastDate: DateTime(2100, 12, 31),
    helpText: 'Attendance date',
  );
  return picked == null ? null : DateOnly.from(picked);
}
