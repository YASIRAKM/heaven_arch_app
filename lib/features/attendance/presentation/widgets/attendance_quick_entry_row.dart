import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_employee_option.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_display.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_quick_entry_draft.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/quick_entry_row_errors.dart';

/// One employee on the quick-entry screen: who, what is already recorded
/// that day, a status choice and the two overtime fields (the API keeps
/// hours and shifts apart; UX 4.4 "explicit hours/shifts unit").
class AttendanceQuickEntryRow extends StatelessWidget {
  const AttendanceQuickEntryRow({
    required this.employee,
    required this.draft,
    required this.errors,
    required this.generation,
    required this.onStatusChanged,
    required this.onOvertimeHoursChanged,
    required this.onOvertimeShiftsChanged,
    required this.onOpenExisting,
    this.existing,
    super.key,
  });

  final AttendanceEmployeeOption employee;

  /// The row already recorded for this employee on the day, if visible.
  final AttendanceRecord? existing;
  final QuickEntryRowDraft draft;
  final QuickEntryRowErrors errors;

  /// Text fields restart when this changes (the rows were emptied).
  final int generation;
  final ValueChanged<AttendanceStatus?> onStatusChanged;
  final ValueChanged<String> onOvertimeHoursChanged;
  final ValueChanged<String> onOvertimeShiftsChanged;
  final ValueChanged<String> onOpenExisting;

  static const double _wideFrom = 760;

  @override
  Widget build(BuildContext context) {
    final who = _Who(
      employee: employee,
      existing: existing,
      onOpenExisting: onOpenExisting,
    );
    final status = _StatusChoice(
      employeeName: employee.fullName,
      selected: draft.status,
      error: errors.status,
      onChanged: onStatusChanged,
    );
    final overtime = Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _OvertimeField(
          key: ValueKey('${employee.id}.hours.$generation'),
          label: 'OT hours',
          semanticLabel: 'Overtime hours for ${employee.fullName}',
          initial: draft.overtimeHours,
          error: errors.hours,
          onChanged: onOvertimeHoursChanged,
        ),
        _OvertimeField(
          key: ValueKey('${employee.id}.shifts.$generation'),
          label: 'OT shifts',
          semanticLabel: 'Overtime shifts for ${employee.fullName}',
          initial: draft.overtimeShifts,
          error: errors.shifts,
          onChanged: onOvertimeShiftsChanged,
        ),
      ],
    );
    final other = errors.other;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: context.colorScheme.outlineVariant),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= _wideFrom;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              if (wide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 16,
                  children: [
                    Expanded(flex: 3, child: who),
                    Expanded(flex: 4, child: status),
                    overtime,
                  ],
                )
              else ...[
                who,
                status,
                overtime,
              ],
              if (other != null)
                Text(
                  other,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.error,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _Who extends StatelessWidget {
  const _Who({
    required this.employee,
    required this.existing,
    required this.onOpenExisting,
  });

  final AttendanceEmployeeOption employee;
  final AttendanceRecord? existing;
  final ValueChanged<String> onOpenExisting;

  @override
  Widget build(BuildContext context) {
    final existing = this.existing;
    final muted = context.textTheme.bodySmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    final role = employee.role;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 2,
      children: [
        Text(
          employee.fullName,
          style: context.textTheme.titleSmall,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        if (role != null) Text(role, style: muted),
        if (existing != null)
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 4,
            children: [
              Text(
                'Already recorded: ${existing.status.label}'
                ' · ${existing.allocationLabel}',
                style: muted,
              ),
              TextButton(
                onPressed: () => onOpenExisting(existing.id),
                child: Text(
                  'Open',
                  semanticsLabel:
                      'Open the recorded row for ${employee.fullName}',
                ),
              ),
            ],
          ),
      ],
    );
  }
}

class _StatusChoice extends StatelessWidget {
  const _StatusChoice({
    required this.employeeName,
    required this.selected,
    required this.error,
    required this.onChanged,
  });

  final String employeeName;
  final AttendanceStatus? selected;
  final String? error;
  final ValueChanged<AttendanceStatus?> onChanged;

  @override
  Widget build(BuildContext context) {
    final error = this.error;
    return Semantics(
      container: true,
      label: 'Attendance for $employeeName',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4,
        children: [
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final status in AttendanceStatus.recordable)
                ChoiceChip(
                  label: Text(status.label),
                  selected: selected == status,
                  // Choosing the selected status again leaves the employee
                  // out of the request.
                  onSelected: (on) => onChanged(on ? status : null),
                ),
            ],
          ),
          if (error != null)
            Text(
              error,
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colorScheme.error,
              ),
            ),
        ],
      ),
    );
  }
}

class _OvertimeField extends StatefulWidget {
  const _OvertimeField({
    required this.label,
    required this.semanticLabel,
    required this.initial,
    required this.error,
    required this.onChanged,
    super.key,
  });

  final String label;
  final String semanticLabel;
  final String initial;
  final String? error;
  final ValueChanged<String> onChanged;

  @override
  State<_OvertimeField> createState() => _OvertimeFieldState();
}

class _OvertimeFieldState extends State<_OvertimeField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initial);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      child: Semantics(
        label: widget.semanticLabel,
        child: TextField(
          controller: _controller,
          onChanged: widget.onChanged,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.next,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp('[0-9.]')),
          ],
          decoration: InputDecoration(
            labelText: widget.label,
            hintText: '0',
            errorText: widget.error,
            errorMaxLines: 3,
            isDense: true,
          ),
        ),
      ),
    );
  }
}
