import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/reports/domain/entities/share_link.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_labels.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/report_link_box.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/module_dialog_frame.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

/// One share link: its state, expiry, downloads and URL, with Copy and,
/// for Owner or Administrator on an active link, Revoke.
class ShareLinkDialog extends StatelessWidget {
  const ShareLinkDialog({
    required this.link,
    required this.url,
    required this.state,
    required this.onCopyLink,
    required this.onClose,
    this.onOpenLink,
    this.onRevoke,
    super.key,
  });

  final ShareLink link;

  /// The absolute link.
  final String url;
  final ShareLinkState state;
  final ValueChanged<String> onCopyLink;
  final ValueChanged<String>? onOpenLink;
  final VoidCallback onClose;

  /// Null when the link cannot be revoked here.
  final VoidCallback? onRevoke;

  @override
  Widget build(BuildContext context) {
    final revoke = onRevoke;
    final revokedAt = link.revokedAtUtc;
    return ModuleDialogFrame(
      title: link.label ?? 'Share link',
      subtitle:
          'Anyone with this link can download the file until it expires or '
          'is revoked.',
      maxWidth: 560,
      onClose: onClose,
      actions: [
        if (revoke != null)
          OutlinedButton(onPressed: revoke, child: const Text('Revoke link')),
        FilledButton(onPressed: onClose, child: const Text('Done')),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          DetailFieldList(
            fields: [
              DetailField(
                label: 'Status',
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: StatusBadge(label: state.label, tone: state.tone),
                ),
              ),
              DetailField(
                label: 'Shares',
                value: link.exportId != null ? 'Export file' : 'Attachment',
              ),
              DetailField(
                label: 'Expires',
                value: formatDateTime(link.expiresAtUtc),
              ),
              DetailField(label: 'Downloads', value: '${link.downloadCount}'),
              if (revokedAt != null)
                DetailField(
                  label: 'Revoked',
                  value: formatDateTime(revokedAt),
                ),
            ],
          ),
          if (state == ShareLinkState.active)
            ReportLinkBox(
              label: 'Share link',
              link: url,
              onOpen: onOpenLink == null ? null : () => onOpenLink!(url),
              onCopy: () => onCopyLink(url),
            ),
        ],
      ),
    );
  }
}
