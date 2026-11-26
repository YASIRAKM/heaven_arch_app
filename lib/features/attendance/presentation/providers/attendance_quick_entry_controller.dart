import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_quick_entry_draft.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_quick_entry_state.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/record_attendance_bulk_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'attendance_quick_entry_controller.g.dart';

/// The quick-entry input for the day [date]. Keyed by date, so changing the
/// date starts a fresh form. Saving goes through
/// [RecordAttendanceBulkController] for the same date.
@riverpod
class AttendanceQuickEntryController extends _$AttendanceQuickEntryController {
  @override
  AttendanceQuickEntryState build(DateTime date) =>
      const AttendanceQuickEntryState();

  AttendanceQuickEntryDraft get _draft => state.draft;

  void setStatus(String employeeId, AttendanceStatus? status) =>
      state = state.edited(
        AttendanceQuickEntryDraft.errorKey(employeeId, 'status'),
        _draft.withRow(employeeId, _draft.row(employeeId).withStatus(status)),
      );

  void setOvertimeHours(String employeeId, String text) => state = state.edited(
    AttendanceQuickEntryDraft.errorKey(employeeId, 'overtimeHours'),
    _draft.withRow(
      employeeId,
      _draft.row(employeeId).withOvertimeHours(text),
    ),
  );

  void setOvertimeShifts(String employeeId, String text) =>
      state = state.edited(
        AttendanceQuickEntryDraft.errorKey(employeeId, 'overtimeShifts'),
        _draft.withRow(
          employeeId,
          _draft.row(employeeId).withOvertimeShifts(text),
        ),
      );

  void setProject(String? projectId) => state = state.edited(
    AttendanceQuickEntryDraft.projectKey,
    _draft.withProject(projectId),
  );

  void setOverwrite({required bool value}) =>
      state = state.copyWith(draft: _draft.withOverwrite(value: value));

  /// Gives every listed employee [status], keeping typed overtime.
  void markAll(Iterable<String> employeeIds, AttendanceStatus status) =>
      state = state.copyWith(
        draft: _draft.markAll(employeeIds, status),
        localErrors: const {},
      );

  /// Empties every row, keeping the project and the overwrite choice.
  void clearRows() => state = state.copyWith(
    draft: _draft.cleared(),
    localErrors: const {},
    dismissedServerErrors: const {},
    generation: state.generation + 1,
  );

  /// Shows the problems that stop a request being built, before anything is
  /// asked or sent. True when the input can be sent.
  bool validate({
    required List<String> employeeOrder,
    required bool projectRequired,
  }) {
    final submission = _draft.submit(
      date: date,
      employeeOrder: employeeOrder,
      projectRequired: projectRequired,
    );
    state = state.copyWith(localErrors: submission.errors);
    return submission.request != null;
  }

  /// Builds the request from the rows with a status, in [employeeOrder], and
  /// sends it. Local problems stop it before any call. On success the rows
  /// are emptied (the day's recorded rows refresh to show what was saved);
  /// on failure the input stays for correction.
  Future<void> submit({
    required List<String> employeeOrder,
    required bool projectRequired,
  }) async {
    final bulkProvider = recordAttendanceBulkControllerProvider(date);
    if (ref.read(bulkProvider).isLoading) return;
    final submission = _draft.submit(
      date: date,
      employeeOrder: employeeOrder,
      projectRequired: projectRequired,
    );
    final request = submission.request;
    if (request == null) {
      state = state.copyWith(localErrors: submission.errors);
      return;
    }
    state = state.copyWith(
      localErrors: const {},
      sentEmployeeIds: submission.employeeIds,
      dismissedServerErrors: const {},
    );
    await ref.read(bulkProvider.notifier).submit(request);
    if (!ref.mounted) return;
    final saved = ref.read(bulkProvider);
    if (saved.hasValue && !saved.hasError && saved.value != null) {
      clearRows();
    }
  }
}
