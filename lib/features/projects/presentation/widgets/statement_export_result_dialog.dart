import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_statement_export.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/projects/project_labels.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/module_dialog_frame.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Display name of an export format.
String exportFormatLabel(ProjectExportFormat format) => switch (format) {
  ProjectExportFormat.pdf => 'PDF',
  ProjectExportFormat.xlsx => 'Excel (XLSX)',
  ProjectExportFormat.csv => 'CSV',
  ProjectExportFormat.unknown => 'File',
};

/// The server's answer to a statement export: the file and its download
/// link, or why it failed. The download opens only from a button press, so
/// browsers do not block it as a pop-up. A View: data and callbacks only.
class StatementExportResultDialog extends StatelessWidget {
  const StatementExportResultDialog({
    required this.export,
    required this.downloadLink,
    required this.onDownload,
    required this.onCopyLink,
    required this.onClose,
    super.key,
  });

  final ProjectStatementExport export;

  /// The absolute signed link, or null when the server gave none.
  final Uri? downloadLink;
  final ValueChanged<Uri> onDownload;
  final ValueChanged<Uri> onCopyLink;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final link = downloadLink;
    final ready =
        export.status == ProjectExportStatus.completed && link != null;
    final format = exportFormatLabel(export.format);
    final size = export.sizeBytes;
    return ModuleDialogFrame(
      title: ready ? 'Statement ready' : 'Export did not finish',
      subtitle: '$format · project statement',
      maxWidth: 520,
      onClose: onClose,
      actions: [
        if (ready)
          OutlinedButton.icon(
            onPressed: () => onCopyLink(link),
            icon: const Icon(LucideIcons.copy, size: 16),
            label: const Text('Copy link'),
          ),
        if (ready)
          FilledButton.icon(
            onPressed: () => onDownload(link),
            icon: const Icon(LucideIcons.download, size: 16),
            label: Text('Download $format'),
          )
        else
          FilledButton(onPressed: onClose, child: const Text('Close')),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          if (ready) ...[
            SelectableText(
              export.fileName ?? 'Project statement',
              style: context.textTheme.titleSmall,
            ),
            Text(
              [
                format,
                if (size != null) formatFileSize(size),
                'File kept until ${formatDateTime(export.expiresAtUtc)}',
              ].join(' · '),
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
            const Callout(
              message:
                  'The download link expires within minutes. Export again '
                  'for a new one. Exporting changes no ledger entry.',
            ),
          ] else
            Callout(
              tone: CalloutTone.danger,
              message:
                  export.error ??
                  'The server did not return a file '
                      '(status: ${export.status.name}). Try exporting again.',
            ),
        ],
      ),
    );
  }
}
