import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_result.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_employee_option.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_project_option.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record_set.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_quick_entry_draft.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_quick_entry_state.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_route_query.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/quick_entry_row_errors.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/quick_entry_save_status.dart';
import 'package:heavens_architecture/features/attendance/presentation/widgets/attendance_quick_entry_row.dart';
import 'package:heavens_architecture/features/attendance/presentation/widgets/attendance_view_tabs.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/error_state.dart';
import 'package:heavens_architecture/shared/widgets/loading_state.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:heavens_architecture/shared/widgets/module/module_page_frame.dart';
import 'package:heavens_architecture/shared/widgets/module/module_tab_bar.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/page_header.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Quick entry (UX 4.4 "daily register/quick entry"): one day for many
/// employees in a single `POST /attendance/bulk`. Data and callbacks only;
/// `AttendanceQuickEntryPage` binds it.
class AttendanceQuickEntryView extends StatelessWidget {
  const AttendanceQuickEntryView({
    required this.date,
    required this.employees,
    required this.projects,
    required this.dayRecords,
    required this.state,
    required this.errors,
    required this.save,
    required this.projectRequired,
    required this.onViewChanged,
    required this.onPickDate,
    required this.onStatusChanged,
    required this.onOvertimeHoursChanged,
    required this.onOvertimeShiftsChanged,
    required this.onProjectChanged,
    required this.onOverwriteChanged,
    required this.onMarkAll,
    required this.onClearRows,
    required this.onSave,
    required this.onOpenRecord,
    required this.onRetry,
    this.onReviewPayroll,
    this.returnContext,
    this.onReturn,
    super.key,
  });

  final DateTime date;
  final AsyncValue<List<AttendanceEmployeeOption>> employees;
  final AsyncValue<List<AttendanceProjectOption>> projects;

  /// Rows already recorded on [date] that the user can see.
  final AsyncValue<AttendanceRecordSet> dayRecords;
  final AttendanceQuickEntryState state;

  /// Errors to show, keyed like [AttendanceQuickEntryDraft.errorKey].
  final Map<String, String> errors;
  final QuickEntrySaveStatus save;

  /// A Site Supervisor must allocate the rows to an assigned project.
  final bool projectRequired;

  final ValueChanged<AttendanceView> onViewChanged;
  final VoidCallback onPickDate;
  final void Function(String employeeId, AttendanceStatus? status)
  onStatusChanged;
  final void Function(String employeeId, String text) onOvertimeHoursChanged;
  final void Function(String employeeId, String text) onOvertimeShiftsChanged;
  final ValueChanged<String?> onProjectChanged;
  final ValueChanged<bool> onOverwriteChanged;

  /// Marks every listed employee not yet recorded for the day with the
  /// status.
  final ValueChanged<AttendanceStatus> onMarkAll;
  final VoidCallback onClearRows;
  final VoidCallback onSave;

  /// Opens an already recorded row by id.
  final ValueChanged<String> onOpenRecord;
  final VoidCallback onRetry;
  final VoidCallback? onReviewPayroll;
  final ReturnContext? returnContext;
  final VoidCallback? onReturn;

  @override
  Widget build(BuildContext context) {
    final back = returnContext;
    final returnTap = onReturn;
    final payroll = onReviewPayroll;
    return ModulePageFrame(
      header: [
        PageHeader(
          eyebrow: 'Operations',
          title: 'Attendance',
          subtitle:
              'Daily presence and optional project allocation, ready for '
              'weekly review.',
          actions: [
            if (payroll != null)
              ModuleActionButton(
                action: ModuleAction(
                  label: 'Review payroll',
                  icon: LucideIcons.arrowRight,
                  onPressed: payroll,
                ),
              ),
          ],
        ),
        ModuleTabBar(
          options: attendanceViewOptions(
            selected: AttendanceView.entry,
            onChanged: onViewChanged,
            canRecord: true,
          ),
          semanticLabel: 'Attendance views',
        ),
        if (back != null && returnTap != null)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: ReturnLink(returnContext: back, onPressed: returnTap),
          ),
      ],
      body: _Body(view: this),
    );
  }
}

/// Waits for the employee and project lists, then shows the entry form.
class _Body extends StatelessWidget {
  const _Body({required this.view});

  final AttendanceQuickEntryView view;

  @override
  Widget build(BuildContext context) {
    return switch ((view.employees, view.projects)) {
      (AsyncData(value: final people), AsyncData(value: final options)) =>
        _Entry(view: view, employees: people, projects: options),
      (AsyncError(:final error), _) ||
      (_, AsyncError(:final error)) => ErrorState(
        title: 'Could not load the crew and projects',
        message: asyncErrorMessage(error),
        onRetry: isRetryable(error) ? view.onRetry : null,
      ),
      _ => const LoadingState(message: 'Loading the crew and projects'),
    };
  }
}

class _SaveIntent extends Intent {
  const _SaveIntent();
}

/// The settings card, the employee rows and the sticky save bar, with
/// Ctrl+S / Ctrl+Enter (Cmd on macOS) to save.
class _Entry extends StatelessWidget {
  const _Entry({
    required this.view,
    required this.employees,
    required this.projects,
  });

  final AttendanceQuickEntryView view;
  final List<AttendanceEmployeeOption> employees;
  final List<AttendanceProjectOption> projects;

  @override
  Widget build(BuildContext context) {
    final view = this.view;
    final draft = view.state.draft;
    final recorded = view.dayRecords.value;
    return Shortcuts(
      shortcuts: const {
        SingleActivator(LogicalKeyboardKey.keyS, control: true): _SaveIntent(),
        SingleActivator(LogicalKeyboardKey.keyS, meta: true): _SaveIntent(),
        SingleActivator(LogicalKeyboardKey.enter, control: true): _SaveIntent(),
        SingleActivator(LogicalKeyboardKey.enter, meta: true): _SaveIntent(),
      },
      child: Actions(
        actions: {
          _SaveIntent: CallbackAction<_SaveIntent>(
            onInvoke: (_) {
              if (!view.save.isSaving) view.onSave();
              return null;
            },
          ),
        },
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                primary: true,
                itemCount: employees.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _Settings(
                        view: view,
                        projects: projects,
                        employeeCount: employees.length,
                      ),
                    );
                  }
                  final employee = employees[index - 1];
                  return AttendanceQuickEntryRow(
                    key: ValueKey(employee.id),
                    employee: employee,
                    existing: recorded?.forEmployee(employee.id),
                    draft: draft.row(employee.id),
                    errors: QuickEntryRowErrors.of(view.errors, employee.id),
                    generation: view.state.generation,
                    onStatusChanged: (s) =>
                        view.onStatusChanged(employee.id, s),
                    onOvertimeHoursChanged: (t) =>
                        view.onOvertimeHoursChanged(employee.id, t),
                    onOvertimeShiftsChanged: (t) =>
                        view.onOvertimeShiftsChanged(employee.id, t),
                    onOpenExisting: view.onOpenRecord,
                  );
                },
              ),
            ),
            _SaveBar(
              chosen: draft.chosenCount,
              total: employees.length,
              date: view.date,
              save: view.save,
              recordsError: view.errors[AttendanceQuickEntryDraft.recordsKey],
              onSave: view.onSave,
            ),
          ],
        ),
      ),
    );
  }
}

class _Settings extends StatelessWidget {
  const _Settings({
    required this.view,
    required this.projects,
    required this.employeeCount,
  });

  final AttendanceQuickEntryView view;
  final List<AttendanceProjectOption> projects;
  final int employeeCount;

  @override
  Widget build(BuildContext context) {
    final view = this.view;
    final draft = view.state.draft;
    final dayRecords = view.dayRecords;
    return SurfaceCard(
      title: 'Day · ${formatDate(view.date)}',
      subtitle: '$employeeCount active employees',
      trailing: OutlinedButton.icon(
        onPressed: view.onPickDate,
        icon: const Icon(LucideIcons.calendarDays, size: 16),
        label: const Text('Change date'),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: _ProjectField(
                projects: projects,
                selected: draft.projectId,
                required: view.projectRequired,
                error: view.errors[AttendanceQuickEntryDraft.projectKey],
                onChanged: view.onProjectChanged,
              ),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: draft.overwriteExisting,
              onChanged: view.onOverwriteChanged,
              title: const Text('Replace rows already recorded for this day'),
              subtitle: const Text(
                'When off, employees who already have a row are skipped. '
                'When on, a replaced row takes the status, overtime and '
                'project allocation set here and loses its note; the project '
                'allocation decides which project is charged for the labour '
                'when payroll is paid. You are asked before saving. Rows in '
                'an approved or paid payroll week cannot be replaced.',
              ),
            ),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: employeeCount == 0
                      ? null
                      : () => view.onMarkAll(AttendanceStatus.fullDay),
                  icon: const Icon(LucideIcons.checkCheck, size: 16),
                  label: const Text('Mark everyone full day'),
                ),
                TextButton(
                  onPressed: draft.chosenCount == 0 ? null : view.onClearRows,
                  child: const Text('Clear rows'),
                ),
              ],
            ),
            if (dayRecords.value?.records.isNotEmpty ?? false)
              Text(
                '"Mark everyone" leaves employees already recorded for this '
                'day unchanged. Choose them one by one to replace their row.',
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            if (dayRecords.hasError && !dayRecords.hasValue)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  const Callout(
                    tone: CalloutTone.warning,
                    message:
                        'Could not check which employees already have a row '
                        'for this day. The server still skips or replaces '
                        'them as chosen above.',
                  ),
                  TextButton(
                    onPressed: view.onRetry,
                    child: const Text('Try again'),
                  ),
                ],
              ),
            if (employeeCount == 0)
              const Callout(
                message: 'There are no active employees to record.',
              ),
          ],
        ),
      ),
    );
  }
}

class _ProjectField extends StatelessWidget {
  const _ProjectField({
    required this.projects,
    required this.selected,
    required this.required,
    required this.error,
    required this.onChanged,
  });

  final List<AttendanceProjectOption> projects;
  final String? selected;
  final bool required;
  final String? error;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final known = projects.any((p) => p.id == selected);
    return DropdownButtonFormField<String?>(
      initialValue: known ? selected : null,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: required
            ? 'Project allocation (required)'
            : 'Project allocation',
        helperText: required
            ? 'Every row is allocated to this assigned project.'
            : 'Optional. Applies to every row saved.',
        helperMaxLines: 2,
        errorText: error,
      ),
      items: [
        if (!required)
          const DropdownMenuItem<String?>(child: Text('Unassigned')),
        for (final p in projects)
          DropdownMenuItem<String?>(
            value: p.id,
            child: Text(
              p.clientName == null ? p.name : '${p.name} · ${p.clientName}',
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
      onChanged: onChanged,
    );
  }
}

class _SaveBar extends StatelessWidget {
  const _SaveBar({
    required this.chosen,
    required this.total,
    required this.date,
    required this.save,
    required this.recordsError,
    required this.onSave,
  });

  final int chosen;
  final int total;
  final DateTime date;
  final QuickEntrySaveStatus save;
  final String? recordsError;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final failure = save.failureMessage;
    final result = save.result;
    final recordsError = this.recordsError;
    return Container(
      decoration: BoxDecoration(
        color: scheme.surface,
        border: Border(top: BorderSide(color: scheme.outlineVariant)),
      ),
      padding: const EdgeInsets.only(top: 12),
      child: SafeArea(
        top: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8,
          children: [
            if (failure != null)
              Callout(tone: CalloutTone.danger, message: failure),
            if (recordsError != null)
              Callout(tone: CalloutTone.warning, message: recordsError),
            if (result != null && failure == null)
              Callout(message: _resultText(result)),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 8,
              children: [
                Text(
                  '$chosen of $total employees chosen',
                  style: context.textTheme.bodyMedium,
                ),
                Tooltip(
                  message: 'Ctrl+S',
                  child: FilledButton.icon(
                    onPressed: save.isSaving ? null : onSave,
                    icon: save.isSaving
                        ? const SizedBox.square(
                            dimension: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(LucideIcons.save, size: 16),
                    label: Text(
                      save.isSaving ? 'Saving' : 'Save attendance',
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _resultText(AttendanceBulkResult result) =>
      'Saved for ${formatDate(date)}: ${result.created} recorded, '
      '${result.updated} replaced, ${result.skipped} skipped because a row '
      'already existed.';
}
