import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_request.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_result.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_counts_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_day_records_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_detail_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_matrix_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_providers.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_register_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'record_attendance_bulk_controller.g.dart';

/// Quick entry's save (`POST /attendance/bulk`) for the day [date]. `null`
/// data is idle; data is the result the server confirmed; an error holds the
/// `Failure` for the screen, which keeps the user's input. Keyed by date so
/// a result or failure never shows against another day.
@riverpod
class RecordAttendanceBulkController extends _$RecordAttendanceBulkController {
  @override
  FutureOr<AttendanceBulkResult?> build(DateTime date) => null;

  /// Clears a previous result or failure.
  void reset() => state = const AsyncData(null);

  Future<void> submit(AttendanceBulkRequest request) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = await ref.read(recordAttendanceBulkProvider).call(request);
    if (!ref.mounted) return;
    switch (result) {
      case Right(:final value):
        _refreshAttendance();
        state = AsyncData(value);
      case Left(:final value):
        if (value is InvalidStateFailure ||
            value is NotFoundFailure ||
            value is ConflictFailure) {
          // A payroll lock, a missing employee or a concurrent write: the
          // rows already recorded may have changed, so show them afresh.
          ref.invalidate(attendanceDayRecordsControllerProvider(date));
        }
        state = AsyncError(value, StackTrace.current);
    }
  }

  // Every screen that shows attendance rows or their totals. Payroll lives in
  // another feature; its providers are auto-dispose and re-fetch on open.
  void _refreshAttendance() => ref
    ..invalidate(attendanceRegisterControllerProvider)
    ..invalidate(attendanceCountsControllerProvider)
    ..invalidate(attendanceMatrixControllerProvider)
    ..invalidate(attendanceDayRecordsControllerProvider)
    ..invalidate(attendanceDetailControllerProvider);
}
