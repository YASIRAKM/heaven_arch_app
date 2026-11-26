import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_layout.dart';
import 'package:heavens_architecture/app/theme/app_tokens.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// A titled card (`.surface-card` with `.surface-card-header`), used for
/// records, detail sections and workspace tab bodies.
class SurfaceCard extends StatelessWidget {
  const SurfaceCard({
    required this.title,
    required this.child,
    this.subtitle,
    this.trailing,
    this.footnote,
    this.fillHeight = false,
    super.key,
  });

  final String title;
  final String? subtitle;

  /// A header control, such as "Add project" or "View project ledger".
  final Widget? trailing;
  final Widget child;

  /// A short explanatory line under the content (`.activity-note`).
  final String? footnote;

  /// Lets [child] fill the card's height. Set when the card itself is given
  /// a bounded height, such as a records card under a page header.
  final bool fillHeight;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final footnote = this.footnote;
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: scheme.surface,
        border: Border.all(color: scheme.outlineVariant),
        borderRadius: BorderRadius.circular(AppLayout.radiusCard),
        boxShadow: context.tokens.shadowSm,
      ),
      child: Column(
        mainAxisSize: fillHeight ? MainAxisSize.max : MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _CardHeader(title: title, subtitle: subtitle, trailing: trailing),
          if (fillHeight) Expanded(child: child) else child,
          if (footnote != null) _Footnote(text: footnote),
        ],
      ),
    );
  }
}

class _CardHeader extends StatelessWidget {
  const _CardHeader({
    required this.title,
    required this.subtitle,
    required this.trailing,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final compact = context.screenSizeClass == ScreenSize.compact;
    final subtitle = this.subtitle;
    final trailing = this.trailing;
    return Container(
      constraints: BoxConstraints(minHeight: compact ? 59 : 66),
      padding: compact
          ? const EdgeInsets.symmetric(horizontal: 13, vertical: 12)
          : const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: scheme.outlineVariant)),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 15,
        runSpacing: 8,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            spacing: 4,
            children: [
              Semantics(
                header: true,
                child: Text(
                  title,
                  style: TextStyle(
                    fontFamily: AppFonts.heading,
                    fontSize: compact ? 14 : 16,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.03 * (compact ? 14 : 16),
                    color: scheme.onSurface,
                  ),
                ),
              ),
              if (subtitle != null)
                Text(
                  subtitle,
                  style: context.textTheme.labelSmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
            ],
          ),
          ?trailing,
        ],
      ),
    );
  }
}

class _Footnote extends StatelessWidget {
  const _Footnote({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 11),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: scheme.outlineVariant)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 7,
        children: [
          ExcludeSemantics(
            child: Icon(LucideIcons.info, size: 13, color: context.tokens.info),
          ),
          Expanded(
            child: Text(
              text,
              style: context.textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
