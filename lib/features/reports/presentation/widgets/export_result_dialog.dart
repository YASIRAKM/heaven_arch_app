import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_job.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_labels.dart';
import 'package:heavens_architecture/features/reports/presentation/models/reports_copy.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/report_link_box.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/module_dialog_frame.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

/// The server's answer to an export: format, file, size, status, expiry and
/// the download link. A failed export shows the server's error text. Shown
/// only after the server has answered.
class ExportResultDialog extends StatelessWidget {
  const ExportResultDialog({
    required this.job,
    required this.downloadLink,
    required this.onCopyLink,
    required this.onClose,
    this.onOpenLink,
    this.onCreateShare,
    super.key,
  });

  final ExportJob job;

  /// The absolute download link, or null when the job has none.
  final String? downloadLink;
  final ValueChanged<String> onCopyLink;
  final ValueChanged<String>? onOpenLink;
  final VoidCallback onClose;

  /// Null when the role cannot share or the export cannot be shared.
  final VoidCallback? onCreateShare;

  String get _title => switch (job.status) {
    ExportStatus.completed => 'Export ready',
    ExportStatus.failed => 'Export failed',
    ExportStatus.expired => 'Export expired',
    ExportStatus.queued ||
    ExportStatus.running ||
    ExportStatus.unknown => 'Export ${job.status.label.toLowerCase()}',
  };

  @override
  Widget build(BuildContext context) {
    final link = downloadLink;
    final share = onCreateShare;
    return ModuleDialogFrame(
      title: _title,
      subtitle: '${job.reportType.label} · ${job.format.label}',
      maxWidth: 560,
      onClose: onClose,
      actions: [
        if (share != null)
          OutlinedButton(
            onPressed: share,
            child: const Text('Create share link'),
          ),
        FilledButton(onPressed: onClose, child: const Text('Done')),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          if (job.status == ExportStatus.failed)
            Callout(
              message: job.error ?? 'The server could not create this file.',
              tone: CalloutTone.danger,
            ),
          DetailFieldList(
            fields: [
              DetailField(
                label: 'Status',
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: StatusBadge(
                    label: job.status.label,
                    tone: job.status.tone,
                  ),
                ),
              ),
              DetailField(label: 'Format', value: job.format.label),
              DetailField(label: 'File', value: job.fileName),
              DetailField(label: 'Size', value: formatFileSize(job.sizeBytes)),
              DetailField(
                label: 'Created',
                value: formatDateTime(job.createdAtUtc),
              ),
              DetailField(
                label: 'File kept until',
                value: formatDateTime(job.expiresAtUtc),
              ),
            ],
          ),
          if (link != null)
            ReportLinkBox(
              label: 'Download link',
              link: link,
              note: ReportsCopy.linkNote,
              onOpen: onOpenLink == null ? null : () => onOpenLink!(link),
              onCopy: () => onCopyLink(link),
            ),
        ],
      ),
    );
  }
}
