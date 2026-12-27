import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/module_dialog_frame.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// "Capture bill": choose manual entry, photos, PDF or a voice transcript
/// (UX §4.5 capture mode). A View: callbacks only.
class CaptureModeDialog extends StatelessWidget {
  const CaptureModeDialog({
    required this.onManual,
    required this.onVoice,
    required this.onPhotos,
    required this.onPdf,
    required this.onCancel,
    super.key,
  });

  final VoidCallback onManual;
  final VoidCallback onVoice;
  final VoidCallback onPhotos;
  final VoidCallback onPdf;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return ModuleDialogFrame(
      title: 'Capture bill',
      subtitle: 'Choose how to record the source document.',
      maxWidth: 540,
      onClose: onCancel,
      actions: [
        OutlinedButton(onPressed: onCancel, child: const Text('Cancel')),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          const Callout(
            message:
                'Captures and drafts do not affect any ledger. A bill posts '
                'only after an Owner or Administrator confirms its total.',
          ),
          _ModeTile(
            icon: LucideIcons.keyboard,
            title: 'Manual entry',
            subtitle: 'Type the header and every line.',
            onTap: onManual,
          ),
          _ModeTile(
            icon: LucideIcons.mic,
            title: 'Voice transcript',
            subtitle:
                'Record voice, attach audio, or dictate/type what was bought. '
                'The server suggests a draft for you to review.',
            onTap: onVoice,
          ),
          _ModeTile(
            icon: LucideIcons.camera,
            title: 'Photos',
            subtitle:
                'Take camera photos or pick images from storage. The server '
                'reads them and suggests a draft for you to review.',
            onTap: onPhotos,
          ),
          _ModeTile(
            icon: LucideIcons.fileText,
            title: 'PDF',
            subtitle:
                'Upload the bill as a PDF. The server reads it and suggests '
                'a draft for you to review.',
            onTap: onPdf,
          ),
        ],
      ),
    );
  }
}

class _ModeTile extends StatelessWidget {
  const _ModeTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Material(
      color: scheme.surface,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: scheme.outlineVariant),
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        enabled: onTap != null,
        minVerticalPadding: 12,
        leading: Icon(icon, size: 20),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: onTap == null
            ? null
            : const Icon(LucideIcons.arrowRight, size: 16),
        onTap: onTap,
      ),
    );
  }
}
