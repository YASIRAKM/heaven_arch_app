import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_employee_option.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_project_option.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_permissions.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_form_options_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_save_outcome.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/save_attendance_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/widgets/attendance_form_fields.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/error_state.dart';
import 'package:heavens_architecture/shared/widgets/loading_state.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';

/// Opens the record (or, with [existing], edit) attendance form. Resolves to
/// the outcome the server confirmed, or null when cancelled.
Future<AttendanceSaveOutcome?> showAttendanceFormDialog(
  BuildContext context,
  WidgetRef ref, {
  AttendanceRecord? existing,
  DateTime? date,
  String? employeeId,
}) {
  ref.read(saveAttendanceControllerProvider.notifier).reset();
  return showRecordFormDialog<AttendanceSaveOutcome>(
    context: context,
    builder: (_) => AttendanceFormDialog(
      existing: existing,
      date: date,
      employeeId: employeeId,
    ),
  );
}

/// Loads the employee and project choices, then binds
/// [SaveAttendanceController] to a `RecordFormDialog`.
class AttendanceFormDialog extends ConsumerWidget {
  const AttendanceFormDialog({
    this.existing,
    this.date,
    this.employeeId,
    super.key,
  });

  final AttendanceRecord? existing;

  /// Prefilled date for a new row (the register's selected day).
  final DateTime? date;

  /// Prefilled employee for a new row (from a People handoff).
  final String? employeeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(saveAttendanceControllerProvider, (previous, next) {
      final outcome = next.value;
      if ((previous?.isLoading ?? false) && !next.hasError && outcome != null) {
        Navigator.of(context).pop(outcome);
      }
    });
    final projects = ref.watch(attendanceProjectOptionsControllerProvider);
    // An edit cannot change the employee, so it needs no employee list.
    final employees = existing == null
        ? ref.watch(attendanceEmployeeOptionsControllerProvider)
        : const AsyncData(<AttendanceEmployeeOption>[]);
    return switch ((employees, projects)) {
      (AsyncData(value: final e), AsyncData(value: final p)) => _Form(
        employees: e,
        projects: p,
        existing: existing,
        date: date,
        employeeId: employeeId,
      ),
      (AsyncError(:final error), _) ||
      (_, AsyncError(:final error)) => _OptionsError(
        message: asyncErrorMessage(error),
        onRetry: () {
          ref
            ..invalidate(attendanceEmployeeOptionsControllerProvider)
            ..invalidate(attendanceProjectOptionsControllerProvider);
        },
      ),
      _ => const _OptionsLoading(),
    };
  }
}

class _Form extends ConsumerWidget {
  const _Form({
    required this.employees,
    required this.projects,
    required this.existing,
    required this.date,
    required this.employeeId,
  });

  final List<AttendanceEmployeeOption> employees;
  final List<AttendanceProjectOption> projects;
  final AttendanceRecord? existing;
  final DateTime? date;
  final String? employeeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(saveAttendanceControllerProvider);
    final error = state.error;
    final projectRequired = AttendancePermissions.mustAllocateProject(
      ref.watch(currentUserRoleProvider),
    );
    final existing = this.existing;
    final fields = existing == null
        ? AttendanceFormFields.create(
            employees: employees,
            projects: projects,
            projectRequired: projectRequired,
          )
        : AttendanceFormFields.edit(
            record: existing,
            projects: projects,
            projectRequired: projectRequired,
          );
    return RecordFormDialog(
      title: existing == null
          ? 'Record attendance'
          : 'Edit attendance · ${existing.employeeName}',
      subtitle: 'One row per employee per day.',
      note:
          'Saving does not post to any ledger. Approved payroll uses this '
          'attendance.',
      fields: fields.all,
      initialValues: existing == null
          ? fields.initialForNew(
              date: date ?? DateOnly.from(DateTime.now()),
              employeeId: employeeId,
            )
          : fields.initialFrom(existing),
      submitLabel: existing == null ? 'Save attendance' : 'Save changes',
      keyGenerator: ref.read(idempotencyKeyGeneratorProvider),
      isSubmitting: state.isLoading,
      failure: error is Failure ? error : null,
      onSubmit: (submission) {
        final controller = ref.read(saveAttendanceControllerProvider.notifier);
        if (existing == null) {
          unawaited(controller.create(fields.toEntry(submission.values)));
        } else {
          unawaited(
            controller.edit(fields.toChange(existing.id, submission.values)),
          );
        }
      },
      onCancel: () => Navigator.of(context).pop(),
    );
  }
}

class _OptionsLoading extends StatelessWidget {
  const _OptionsLoading();

  @override
  Widget build(BuildContext context) => const Dialog(
    child: Padding(
      padding: EdgeInsets.all(24),
      child: SizedBox(
        height: 160,
        child: LoadingState(message: 'Loading employees and projects'),
      ),
    ),
  );
}

class _OptionsError extends StatelessWidget {
  const _OptionsError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Dialog(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ErrorState(
            title: 'Could not load the form',
            message: message,
            onRetry: onRetry,
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    ),
  );
}
