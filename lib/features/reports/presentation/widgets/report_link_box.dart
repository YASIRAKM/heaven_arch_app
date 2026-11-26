import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// A download or share link the user can select and copy. The app does not
/// open links itself (no launcher dependency), so copying is the action.
class ReportLinkBox extends StatelessWidget {
  const ReportLinkBox({
    required this.label,
    required this.link,
    required this.onCopy,
    this.note,
    super.key,
  });

  final String label;
  final String link;
  final VoidCallback onCopy;
  final String? note;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final note = this.note;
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
            label,
            style: context.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          SelectableText(link, style: context.textTheme.bodySmall),
          if (note != null)
            Text(
              note,
              style: context.textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          Align(
            alignment: Alignment.centerLeft,
            child: OutlinedButton.icon(
              onPressed: onCopy,
              icon: const Icon(LucideIcons.copy, size: 16),
              label: const Text('Copy link'),
            ),
          ),
        ],
      ),
    );
  }
}
