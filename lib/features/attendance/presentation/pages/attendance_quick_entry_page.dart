import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_result.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_employee_option.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_permissions.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_route_query.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/quick_entry_replacements.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/quick_entry_save_status.dart';
import 'package:heavens_architecture/features/attendance/presentation/pages/attendance_navigation.dart';
import 'package:heavens_architecture/features/attendance/presentation/pages/attendance_record_flow.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_day_records_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_form_options_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_quick_entry_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/record_attendance_bulk_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/widgets/attendance_quick_entry_unavailable_view.dart';
import 'package:heavens_architecture/features/attendance/presentation/widgets/attendance_quick_entry_view.dart';
import 'package:heavens_architecture/features/attendance/presentation/widgets/attendance_replace_confirm_dialog.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// `/operations/attendance?view=entry&date=…`: binds
/// [AttendanceQuickEntryView] to the day's input, the crew and project
/// lists, the rows already recorded that day, and the bulk save.
class AttendanceQuickEntryPage extends ConsumerWidget {
  const AttendanceQuickEntryPage({
    required this.query,
    required this.location,
    super.key,
  });

  final AttendanceRouteQuery query;
  final Uri location;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final date = query.date;
    final role = ref.watch(currentUserRoleProvider);
    final returnContext = ReturnContext.fromUri(location);
    final here = AttendanceNavigation.here(location);

    void show(AttendanceRouteQuery next) =>
        AttendanceNavigation.show(context, next, keep: returnContext);

    final bulkProvider = recordAttendanceBulkControllerProvider(date);
    // Registered before any early return, so every build listens.
    ref.listen(bulkProvider, (previous, next) {
      final result = next.value;
      if ((previous?.isLoading ?? false) && !next.hasError && result != null) {
        context.showSnackBar(_savedMessage(result));
      }
    });

    if (!AttendancePermissions.canRecord(role)) {
      // No list requests for a role the API would refuse.
      return AttendanceQuickEntryUnavailableView(
        onViewChanged: (view) => show(query.withView(view)),
        returnContext: returnContext,
        onReturn: returnContext == null
            ? null
            : () => context.go(returnContext.path),
      );
    }

    final employees = ref.watch(attendanceEmployeeOptionsControllerProvider);
    final projects = ref.watch(attendanceProjectOptionsControllerProvider);
    final dayRecords = ref.watch(attendanceDayRecordsControllerProvider(date));
    final entryProvider = attendanceQuickEntryControllerProvider(date);
    final state = ref.watch(entryProvider);
    final bulk = ref.watch(bulkProvider);
    AttendanceQuickEntryController entry() => ref.read(entryProvider.notifier);
    final projectRequired = AttendancePermissions.mustAllocateProject(role);

    final failure = bulk.hasError ? bulk.error : null;
    final serverFields = failure is Failure
        ? failureFieldErrors(failure)
        : const <String, String>{};
    final employeeIds = [
      for (final e in employees.value ?? const <AttendanceEmployeeOption>[])
        e.id,
    ];

    return AttendanceQuickEntryView(
      date: date,
      employees: employees,
      projects: projects,
      dayRecords: dayRecords,
      state: state,
      errors: state.errors(serverFields),
      save: QuickEntrySaveStatus(
        isSaving: bulk.isLoading,
        failureMessage: failure == null ? null : asyncErrorMessage(failure),
        result: bulk.hasError ? null : bulk.value,
      ),
      projectRequired: projectRequired,
      onViewChanged: (view) => show(query.withView(view)),
      onPickDate: () => unawaited(_pickDate(context, show)),
      onStatusChanged: (id, status) => entry().setStatus(id, status),
      onOvertimeHoursChanged: (id, text) => entry().setOvertimeHours(id, text),
      onOvertimeShiftsChanged: (id, text) =>
          entry().setOvertimeShifts(id, text),
      onProjectChanged: (id) => entry().setProject(id),
      onOverwriteChanged: (value) => entry().setOverwrite(value: value),
      onMarkAll: (status) => entry().markAll(
        QuickEntryReplacements.notYetRecorded(employeeIds, dayRecords.value),
        status,
      ),
      onClearRows: () => entry().clearRows(),
      onSave: () => unawaited(
        _save(
          context,
          entry: entry,
          employeeIds: employeeIds,
          projectRequired: projectRequired,
          replacements: () => QuickEntryReplacements.of(
            draft: ref.read(entryProvider).draft,
            employeeOrder: employeeIds,
            dayRecords: ref
                .read(
                  attendanceDayRecordsControllerProvider(date),
                )
                .value,
            seesEveryRow: !projectRequired,
          ),
          allocationLabel: () {
            final id = ref.read(entryProvider).draft.projectId;
            final options = projects.value ?? const [];
            return options.where((p) => p.id == id).firstOrNull?.name ??
                'Unassigned';
          },
        ),
      ),
      onOpenRecord: (id) =>
          context.go(AttendanceNavigation.record(id, back: here)),
      onReviewPayroll: AttendancePermissions.canOpenPayroll(role)
          ? () => context.go(AttendanceNavigation.payroll(date, back: here))
          : null,
      onRetry: () {
        ref
          ..invalidate(attendanceEmployeeOptionsControllerProvider)
          ..invalidate(attendanceProjectOptionsControllerProvider)
          ..invalidate(attendanceDayRecordsControllerProvider(date));
      },
      returnContext: returnContext,
      onReturn: returnContext == null
          ? null
          : () => context.go(returnContext.path),
    );
  }

  /// Checks the input, asks before replacing recorded rows (the API resets
  /// their project allocation and erases their note), then sends.
  Future<void> _save(
    BuildContext context, {
    required AttendanceQuickEntryController Function() entry,
    required List<String> employeeIds,
    required bool projectRequired,
    required QuickEntryReplacements Function() replacements,
    required String Function() allocationLabel,
  }) async {
    if (!entry().validate(
      employeeOrder: employeeIds,
      projectRequired: projectRequired,
    )) {
      return;
    }
    final replacing = replacements();
    if (replacing.needsConfirmation) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (_) => AttendanceReplaceConfirmDialog(
          records: replacing.records,
          checkedAll: replacing.checkedAll,
          allocationLabel: allocationLabel(),
        ),
      );
      if (!(confirmed ?? false) || !context.mounted) return;
    }
    await entry().submit(
      employeeOrder: employeeIds,
      projectRequired: projectRequired,
    );
  }

  Future<void> _pickDate(
    BuildContext context,
    void Function(AttendanceRouteQuery) show,
  ) async {
    final picked = await pickAttendanceDate(context, query.date);
    if (picked != null && context.mounted) show(query.withDate(picked));
  }

  static String _savedMessage(AttendanceBulkResult result) {
    final saved = result.created + result.updated;
    return 'Attendance saved for $saved '
        'employee${saved == 1 ? '' : 's'}'
        '${result.skipped == 0 ? '' : '; ${result.skipped} skipped'}.';
  }
}
