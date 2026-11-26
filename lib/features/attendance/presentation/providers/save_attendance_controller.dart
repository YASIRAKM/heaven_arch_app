import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_change.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_entry.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_counts_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_detail_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_providers.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_register_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_save_outcome.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'save_attendance_controller.g.dart';

/// Records or edits attendance. `null` data is idle; data is the outcome
/// the server confirmed; an error holds the `Failure` for the form.
@riverpod
class SaveAttendanceController extends _$SaveAttendanceController {
  @override
  FutureOr<AttendanceSaveOutcome?> build() => null;

  /// Clears a previous result before a form opens.
  void reset() => state = const AsyncData(null);

  Future<void> create(AttendanceEntry entry) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = await ref.read(recordAttendanceProvider).call(entry);
    if (!ref.mounted) return;
    switch (result) {
      case Right(:final value):
        _saved(value);
      case Left(:final value):
        if (value case ConflictFailure(
          code: ApiErrorCodes.duplicateRecord,
          :final message,
        )) {
          await _pointToExisting(entry, message, value);
        } else {
          state = AsyncError(value, StackTrace.current);
        }
    }
  }

  Future<void> edit(AttendanceChange change) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = await ref.read(updateAttendanceProvider).call(change);
    if (!ref.mounted) return;
    switch (result) {
      case Right(:final value):
        _saved(value);
      case Left(:final value):
        if (value is InvalidStateFailure || value is NotFoundFailure) {
          // Locked by payroll, closed project or gone: show the server's
          // reason and refresh the record behind the form.
          ref.invalidate(
            attendanceDetailControllerProvider(change.attendanceId),
          );
        }
        state = AsyncError(value, StackTrace.current);
    }
  }

  Future<void> _pointToExisting(
    AttendanceEntry entry,
    String message,
    Failure original,
  ) async {
    final found = await ref.read(findExistingAttendanceProvider).call(entry);
    if (!ref.mounted) return;
    final existing = found.toNullable();
    state = existing == null
        ? AsyncError(original, StackTrace.current)
        : AsyncData(
            AttendanceAlreadyRecorded(
              existingId: existing.id,
              message: message,
            ),
          );
  }

  void _saved(AttendanceRecord record) {
    // The register, its totals and this row's page show saved values.
    ref
      ..invalidate(attendanceRegisterControllerProvider)
      ..invalidate(attendanceCountsControllerProvider)
      ..invalidate(attendanceDetailControllerProvider(record.id));
    state = AsyncData(AttendanceSaved(record));
  }
}
