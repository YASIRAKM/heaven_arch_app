import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/reports/domain/rules/report_rules.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_family.dart';
import 'package:heavens_architecture/features/reports/presentation/models/reports_route_state.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

/// "Run preview" (React `RecordDialog` with Report family, From and To).
/// Closes with the preview to open. Nothing is sent to the server here; the
/// preview page loads the report.
class RunPreviewDialog extends ConsumerStatefulWidget {
  const RunPreviewDialog({required this.families, super.key});

  /// The families the role can open.
  final List<ReportFamily> families;

  @override
  ConsumerState<RunPreviewDialog> createState() => _RunPreviewDialogState();
}

class _RunPreviewDialogState extends ConsumerState<RunPreviewDialog> {
  late final SelectFieldSpec<ReportFamily> _family = SelectFieldSpec(
    key: 'report',
    label: 'Report family',
    required: true,
    fullWidth: true,
    options: [
      for (final family in widget.families)
        ModuleOption(value: family, label: family.label),
    ],
  );
  final _from = DateFieldSpec(
    key: 'from',
    label: 'From date',
    helperText: 'Empty: the 1st of the month',
  );
  final _to = DateFieldSpec(
    key: 'to',
    label: 'To date',
    helperText: 'Empty: today',
  );

  Failure? _failure;

  void _submit(RecordFormSubmission submission) {
    final values = submission.values;
    final family = values.get(_family);
    if (family == null) return;
    final from = values.get(_from);
    final to = values.get(_to);
    final invalid = ReportRules.period(from, to);
    if (invalid != null) {
      setState(() => _failure = invalid);
      return;
    }
    Navigator.of(
      context,
    ).pop(ReportsRouteState(family: family, from: from, to: to));
  }

  @override
  Widget build(BuildContext context) {
    return RecordFormDialog(
      title: 'Run preview',
      subtitle: 'Choose a report and its period',
      note: 'A preview is read-only. You can change filters on the preview.',
      fields: [_family, _from, _to],
      submitLabel: 'Open preview',
      keyGenerator: ref.watch(idempotencyKeyGeneratorProvider),
      failure: _failure,
      onSubmit: _submit,
      onCancel: () => Navigator.of(context).pop(),
    );
  }
}
