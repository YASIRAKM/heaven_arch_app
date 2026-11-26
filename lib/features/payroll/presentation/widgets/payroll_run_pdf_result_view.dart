import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_pdf.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_labels.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/module_dialog_frame.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The server's answer to a payroll PDF request: status, file, expiry and
/// the signed download link, which can be opened in the browser or copied.
class PayrollRunPdfResultView extends StatelessWidget {
  const PayrollRunPdfResultView({
    required this.pdf,
    required this.downloadLink,
    required this.onCopyLink,
    required this.onOpenLink,
    required this.onClose,
    super.key,
  });

  final PayrollRunPdf pdf;

  /// The absolute download link, or null when the job has none.
  final String? downloadLink;
  final ValueChanged<String> onCopyLink;

  /// Opens the link outside the app (browser or PDF viewer).
  final ValueChanged<String> onOpenLink;
  final VoidCallback onClose;

  static const linkNote =
      'Anyone with this link can download the PDF until it expires, 30 '
      'minutes after it was issued. Create the PDF again for a fresh link.';

  @override
  Widget build(BuildContext context) {
    final link = downloadLink;
    return ModuleDialogFrame(
      title: pdf.status == PayrollExportStatus.failed
          ? 'Payroll PDF failed'
          : 'Payroll PDF',
      subtitle: 'Payroll run · PDF',
      maxWidth: 560,
      onClose: onClose,
      actions: [FilledButton(onPressed: onClose, child: const Text('Done'))],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          if (pdf.status == PayrollExportStatus.failed)
            Callout(
              message: pdf.error ?? 'The server could not create this file.',
              tone: CalloutTone.danger,
            ),
          DetailFieldList(
            fields: [
              DetailField(
                label: 'Status',
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: StatusBadge(
                    label: pdf.status.label,
                    tone: pdf.status.tone,
                  ),
                ),
              ),
              DetailField(label: 'File', value: pdf.fileName),
              DetailField(
                label: 'Size',
                value: formatPayrollFileSize(pdf.sizeBytes),
              ),
              DetailField(
                label: 'File kept until',
                value: formatDateTime(pdf.expiresAtUtc),
              ),
            ],
          ),
          if (link != null)
            _LinkBox(
              link: link,
              onCopy: () => onCopyLink(link),
              onOpen: () => onOpenLink(link),
            ),
        ],
      ),
    );
  }
}

class _LinkBox extends StatelessWidget {
  const _LinkBox({
    required this.link,
    required this.onCopy,
    required this.onOpen,
  });

  final String link;
  final VoidCallback onCopy;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        border: Border.all(color: scheme.outlineVariant),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Text(
            'Download link',
            style: context.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          SelectableText(link, style: context.textTheme.bodySmall),
          Text(
            PayrollRunPdfResultView.linkNote,
            style: context.textTheme.labelSmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.tonalIcon(
                onPressed: onOpen,
                icon: const Icon(LucideIcons.externalLink, size: 16),
                label: const Text('Open link'),
              ),
              OutlinedButton.icon(
                onPressed: onCopy,
                icon: const Icon(LucideIcons.copy, size: 16),
                label: const Text('Copy link'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
