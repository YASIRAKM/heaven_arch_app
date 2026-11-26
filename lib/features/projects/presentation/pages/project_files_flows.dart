import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/files/file_picker_service.dart';
import 'package:heavens_architecture/core/files/files_providers.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_attachment_upload.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_statement_export.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_statement_export_request.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_upload_file.dart';
import 'package:heavens_architecture/features/projects/presentation/models/project_links.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/project_files_controllers.dart';
import 'package:heavens_architecture/features/projects/presentation/widgets/plan_upload_dialog.dart';
import 'package:heavens_architecture/features/projects/presentation/widgets/statement_export_result_dialog.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/state/async_write_state.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

// The workspace's file flows: uploading plan files, opening a signed file
// link and exporting the ledger statement. Each binds one controller or a
// core file service; the Views stay free of providers.

/// Opens a signed link (relative to the API host) outside the app.
Future<void> openProjectLink(
  BuildContext context,
  WidgetRef ref,
  String link,
) async {
  final Uri uri;
  try {
    uri = ProjectLinks.resolve(ref.read(appConfigProvider).apiBaseUrl, link);
  } on FormatException {
    context.showSnackBar('This file link is not valid. Use Refresh.');
    return;
  }
  try {
    await ref.read(externalLinkLauncherProvider).open(uri);
  } on FileAccessException {
    if (context.mounted) {
      context.showSnackBar('Could not open the file on this device.');
    }
  }
}

/// Add plan files. Returns the attachments the server created, or null
/// when cancelled.
Future<List<ProjectAttachment>?> showPlanUploadFlow(
  BuildContext context,
  WidgetRef ref, {
  required String projectId,
  required String projectName,
}) {
  ref.read(addProjectAttachmentsControllerProvider.notifier).reset();
  return showRecordFormDialog<List<ProjectAttachment>>(
    context: context,
    builder: (dialogContext) =>
        _PlanUploadBinder(projectId: projectId, projectName: projectName),
  );
}

/// Holds the chosen files and binds [PlanUploadDialog] to
/// [addProjectAttachmentsControllerProvider] and the device picker.
class _PlanUploadBinder extends ConsumerStatefulWidget {
  const _PlanUploadBinder({required this.projectId, required this.projectName});

  final String projectId;
  final String projectName;

  @override
  ConsumerState<_PlanUploadBinder> createState() => _PlanUploadBinderState();
}

class _PlanUploadBinderState extends ConsumerState<_PlanUploadBinder> {
  final _files = <ProjectUploadFile>[];
  Failure? _pickFailure;

  Future<void> _choose() async {
    final picked = await guard(
      () => ref
          .read(filePickerServiceProvider)
          .pickFiles(kind: PickableFileKind.imageOrPdf, allowMultiple: true),
    );
    if (!mounted) return;
    final failure = picked.getLeft().toNullable();
    final files = picked.getRight().toNullable() ?? const <UploadFile>[];
    setState(() {
      _pickFailure = failure;
      _files.addAll(files.map(_toUploadFile));
    });
  }

  static ProjectUploadFile _toUploadFile(UploadFile file) => ProjectUploadFile(
    fileName: file.fileName,
    bytes: file.bytes,
    contentType: file.contentType,
  );

  void _submit(PlanUploadValues values) => unawaited(
    ref
        .read(addProjectAttachmentsControllerProvider.notifier)
        .upload(
          ProjectAttachmentUpload(
            projectId: widget.projectId,
            type: values.type,
            title: values.title,
            files: List.unmodifiable(_files),
          ),
        ),
  );

  @override
  Widget build(BuildContext context) {
    ref.listen(addProjectAttachmentsControllerProvider, (previous, next) {
      final created = confirmedValue(previous, next);
      if (created != null) Navigator.of(context).pop(created);
      // The server may already hold these files and the endpoint is not
      // idempotent: drop them so a second press cannot store them twice.
      final failure = failureOf(next);
      if ((previous?.isLoading ?? false) &&
          failure != null &&
          isPlanUploadOutcomeUnknown(failure)) {
        setState(_files.clear);
      }
    });
    final state = ref.watch(addProjectAttachmentsControllerProvider);
    final failure = failureOf(state);
    return PlanUploadDialog(
      projectName: widget.projectName,
      files: [
        for (final f in _files)
          ChosenPlanFile(name: f.fileName, sizeBytes: f.bytes.length),
      ],
      onChoose: () => unawaited(_choose()),
      onRemove: (index) => setState(() => _files.removeAt(index)),
      onSubmit: _submit,
      onCancel: () => Navigator.of(context).pop(),
      pickFailure: _pickFailure,
      failure: failure,
      outcomeUnknown: failure != null && isPlanUploadOutcomeUnknown(failure),
      isSubmitting: state.isLoading,
    );
  }
}

const _formatField = SelectFieldSpec<ProjectExportFormat>(
  key: 'format',
  label: 'Format',
  required: true,
  fullWidth: true,
  options: [
    ModuleOption(value: ProjectExportFormat.pdf, label: 'PDF'),
    ModuleOption(value: ProjectExportFormat.xlsx, label: 'Excel (XLSX)'),
    ModuleOption(value: ProjectExportFormat.csv, label: 'CSV'),
  ],
);

/// What period an export covers, as the server resolves it
/// (`DateRange.Resolve`: a missing `to` is today, a missing `from` the
/// first of `to`'s month).
String exportPeriodNote(DateTime? from, DateTime? to) {
  if (from == null && to == null) {
    return 'No dates are set on the ledger, so the server exports the '
        'current month up to today. Set From and To on the ledger to export '
        'another period.';
  }
  final start = from == null ? 'the first of that month' : formatDate(from);
  final end = to == null ? 'today' : formatDate(to);
  return 'Covers $start to $end, as set on the ledger.';
}

/// Export the project statement for the ledger's range, then show the
/// file. Nothing is changed on the server besides creating the file.
Future<void> showStatementExportFlow(
  BuildContext context,
  WidgetRef ref, {
  required String projectId,
  required String projectName,
  DateTime? from,
  DateTime? to,
}) async {
  ref.read(projectStatementExportControllerProvider.notifier).reset();
  final keyGenerator = ref.read(idempotencyKeyGeneratorProvider);
  final export = await showRecordFormDialog<ProjectStatementExport>(
    context: context,
    builder: (dialogContext) => Consumer(
      builder: (context, ref, _) {
        ref.listen(projectStatementExportControllerProvider, (previous, next) {
          final done = confirmedValue(previous, next);
          if (done != null) Navigator.of(dialogContext).pop(done);
        });
        final state = ref.watch(projectStatementExportControllerProvider);
        return RecordFormDialog(
          title: 'Export project statement',
          subtitle: projectName,
          note: exportPeriodNote(from, to),
          fields: const [_formatField],
          initialValues: const RecordFormValues.empty().set(
            _formatField,
            ProjectExportFormat.pdf,
          ),
          submitLabel: 'Export',
          keyGenerator: keyGenerator,
          isSubmitting: state.isLoading,
          failure: failureOf(state),
          onSubmit: (submission) => unawaited(
            ref
                .read(projectStatementExportControllerProvider.notifier)
                .export(
                  ProjectStatementExportRequest(
                    projectId: projectId,
                    format:
                        submission.values.get(_formatField) ??
                        ProjectExportFormat.pdf,
                    from: from,
                    to: to,
                    idempotencyKey: submission.idempotencyKey,
                  ),
                ),
          ),
          onCancel: () => Navigator.of(dialogContext).pop(),
        );
      },
    ),
  );
  if (export == null || !context.mounted) return;
  final download = export.downloadUrl;
  Uri? link;
  if (download != null) {
    try {
      link = ProjectLinks.resolve(
        ref.read(appConfigProvider).apiBaseUrl,
        download,
      );
    } on FormatException {
      link = null;
    }
  }
  await showRecordFormDialog<void>(
    context: context,
    builder: (dialogContext) => StatementExportResultDialog(
      export: export,
      downloadLink: link,
      onDownload: (uri) =>
          unawaited(openProjectLink(dialogContext, ref, uri.toString())),
      onCopyLink: (uri) => unawaited(_copy(dialogContext, uri.toString())),
      onClose: () => Navigator.of(dialogContext).pop(),
    ),
  );
}

Future<void> _copy(BuildContext context, String link) async {
  await Clipboard.setData(ClipboardData(text: link));
  if (context.mounted) context.showSnackBar('Link copied');
}
