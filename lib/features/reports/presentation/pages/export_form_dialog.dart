import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_job.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_query.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_export_request.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_family.dart';
import 'package:heavens_architecture/features/reports/presentation/models/reports_copy.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/export_action_controller.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/report_mutation.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

/// Opens the export form for the report on screen. Completes with the job
/// once the server has answered, or null when cancelled.
Future<ExportJob?> showExportFormDialog(
  BuildContext context, {
  required ReportFamily family,
  required ReportQuery query,
  String? scopeNotice,
}) => showRecordFormDialog<ExportJob>(
  context: context,
  builder: (_) => ExportFormDialog(
    family: family,
    query: query,
    scopeNotice: scopeNotice,
  ),
);

/// Binds [ExportActionController] to the export form (`POST /exports`).
/// One idempotency key per intent comes from the form and is reused on
/// retry. It closes only after the server answers.
class ExportFormDialog extends ConsumerWidget {
  const ExportFormDialog({
    required this.family,
    required this.query,
    this.scopeNotice,
    super.key,
  });

  final ReportFamily family;
  final ReportQuery query;

  /// The preview's warning about what the filters do not narrow, repeated
  /// so the exported file's scope is not misread either.
  final String? scopeNotice;

  static const format = SelectFieldSpec<ExportFormat>(
    key: 'format',
    label: 'Format',
    required: true,
    options: [
      ModuleOption(value: ExportFormat.pdf, label: 'PDF'),
      ModuleOption(value: ExportFormat.xlsx, label: 'XLSX'),
      ModuleOption(value: ExportFormat.csv, label: 'CSV'),
    ],
  );

  static const attachments = SelectFieldSpec<bool>(
    key: 'includeAttachments',
    label: 'Attachment list',
    helperText: "Adds the project's attachment list to the statement",
    options: [
      ModuleOption(value: true, label: 'Include'),
      ModuleOption(value: false, label: 'Leave out'),
    ],
  );

  String get _period {
    final from = query.from;
    final to = query.to;
    if (from == null && to == null) return 'Current month';
    final start = from == null ? '1st of the month' : formatDate(from);
    final end = to == null ? 'today' : formatDate(to);
    return '$start – $end';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(exportActionControllerProvider, (_, next) {
      if (next case ReportMutationDone<ExportJob>(:final value)) {
        Navigator.of(context).pop(value);
      }
    });
    final state = ref.watch(exportActionControllerProvider);
    final withAttachments = family == ReportFamily.projectStatement;
    return RecordFormDialog(
      title: 'Export ${family.label}',
      subtitle: switch (scopeNotice) {
        final notice? => '$_period. $notice',
        null => _period,
      },
      note: ReportsCopy.exportNote,
      fields: [format, if (withAttachments) attachments],
      initialValues: const RecordFormValues.empty()
          .set(format, ExportFormat.pdf)
          .set(attachments, false),
      submitLabel: 'Create export',
      keyGenerator: ref.watch(idempotencyKeyGeneratorProvider),
      isSubmitting: state.isRunning,
      failure: state.failure,
      onSubmit: (submission) => unawaited(
        ref
            .read(exportActionControllerProvider.notifier)
            .create(
              reportExportRequest(
                family: family,
                query: query,
                format: submission.values.get(format) ?? ExportFormat.pdf,
                includeAttachments: submission.values.get(attachments) ?? false,
              ),
              idempotencyKey: submission.idempotencyKey,
            ),
      ),
      onCancel: () => Navigator.of(context).pop(),
    );
  }
}
