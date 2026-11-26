import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_tokens.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

enum StatusTone { success, warning, danger, info, neutral }

/// Status chip. Each feature maps its status enum to a [StatusTone] with an
/// exhaustive `switch`, so a new status cannot silently pick the wrong tone.
class StatusBadge extends StatelessWidget {
  const StatusBadge({required this.label, required this.tone, super.key});

  final String label;
  final StatusTone tone;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final scheme = context.colorScheme;
    final (background, foreground, icon) = switch (tone) {
      StatusTone.success => (
        tokens.successSoft,
        tokens.success,
        LucideIcons.check,
      ),
      StatusTone.warning => (
        tokens.warningSoft,
        tokens.warning,
        LucideIcons.clock3,
      ),
      StatusTone.danger => (
        scheme.errorContainer,
        scheme.error,
        LucideIcons.info,
      ),
      StatusTone.info => (tokens.infoSoft, tokens.info, null),
      StatusTone.neutral => (
        scheme.surfaceContainerHigh,
        scheme.onSurfaceVariant,
        null,
      ),
    };
    return Container(
      constraints: const BoxConstraints(minHeight: 23),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      // Text.rich rather than a Row, so a long label wraps instead of
      // overflowing and the badge works in unbounded parents.
      child: Text.rich(
        TextSpan(
          children: [
            if (icon != null)
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: Padding(
                  padding: const EdgeInsets.only(right: 5),
                  child: ExcludeSemantics(
                    child: Icon(icon, size: 11, color: foreground),
                  ),
                ),
              ),
            TextSpan(text: label),
          ],
        ),
        style: context.textTheme.labelSmall?.copyWith(color: foreground),
      ),
    );
  }
}
