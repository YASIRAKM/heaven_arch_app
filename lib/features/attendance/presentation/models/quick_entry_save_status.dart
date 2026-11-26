import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_result.dart';

/// What the save bar reports about the last save.
@immutable
final class QuickEntrySaveStatus {
  const QuickEntrySaveStatus({
    this.isSaving = false,
    this.failureMessage,
    this.result,
  });

  final bool isSaving;

  /// A request-level failure (payroll lock, closed project, network...).
  final String? failureMessage;

  /// What the server confirmed for the last save.
  final AttendanceBulkResult? result;
}
