import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_layout.dart';
import 'package:heavens_architecture/app/theme/app_tokens.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

enum CalloutTone { info, warning, danger }

/// Inline message beside the content it concerns. It is a live region, so a
/// message that appears after a failed action is announced.
class Callout extends StatelessWidget {
  const Callout({
    required this.message,
    this.tone = CalloutTone.info,
    super.key,
  });

  final String message;
  final CalloutTone tone;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final scheme = context.colorScheme;
    final (background, border, iconColor, icon) = switch (tone) {
      CalloutTone.info => (
        scheme.surfaceContainerHigh,
        scheme.outlineVariant,
        tokens.info,
        LucideIcons.info,
      ),
      CalloutTone.warning => (
        tokens.warningSoft,
        Color.lerp(scheme.outlineVariant, tokens.warning, 0.25)!,
        tokens.warning,
        LucideIcons.info,
      ),
      CalloutTone.danger => (
        scheme.errorContainer,
        Color.lerp(scheme.outlineVariant, scheme.error, 0.25)!,
        scheme.error,
        LucideIcons.circleAlert,
      ),
    };
    return Semantics(
      container: true,
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
        decoration: BoxDecoration(
          color: background,
          border: Border.all(color: border),
          borderRadius: BorderRadius.circular(AppLayout.radiusCallout),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 9,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 1),
              child: ExcludeSemantics(
                child: Icon(icon, size: 15, color: iconColor),
              ),
            ),
            Expanded(
              child: Text(
                message,
                style: context.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
