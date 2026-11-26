import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_display.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';

/// Asks before a quick-entry save replaces rows already recorded for the
/// day, naming each one and what it loses. Pops `true` to save.
class AttendanceReplaceConfirmDialog extends StatelessWidget {
  const AttendanceReplaceConfirmDialog({
    required this.records,
    required this.checkedAll,
    required this.allocationLabel,
    super.key,
  });

  /// Recorded rows that will be replaced.
  final List<AttendanceRecord> records;

  /// False when the day's rows could not all be read.
  final bool checkedAll;

  /// The project allocation every replaced row takes ("Unassigned" when
  /// none).
  final String allocationLabel;

  @override
  Widget build(BuildContext context) {
    final muted = context.textTheme.bodySmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    final count = records.length;
    return AlertDialog(
      title: Text(
        count == 0
            ? 'Replace rows already recorded?'
            : 'Replace $count recorded row${count == 1 ? '' : 's'}?',
      ),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              Text(
                'Each replaced row takes the status and overtime set on this '
                'screen (blank overtime saves as 0) and the project '
                'allocation "$allocationLabel". Its note is erased. The '
                'project allocation decides which project is charged for '
                "this day's labour when payroll is paid.",
              ),
              for (final r in records)
                Text(
                  '${r.employeeName}: now ${r.status.label} · '
                  '${r.allocationLabel} · overtime ${r.overtimeSummary}'
                  '${_noteText(r.note)}',
                  style: muted,
                ),
              if (!checkedAll)
                const Callout(
                  tone: CalloutTone.warning,
                  message:
                      'Not every row for this day could be checked. Any other '
                      'chosen employee who already has a row is replaced the '
                      'same way.',
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text('Replace and save'),
        ),
      ],
    );
  }

  static String _noteText(String? note) {
    final text = note?.trim() ?? '';
    return text.isEmpty ? '' : ' · note "$text" will be erased';
  }
}
