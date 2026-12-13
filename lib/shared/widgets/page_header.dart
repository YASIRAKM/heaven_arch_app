import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';

/// Title block at the top of a page. Actions sit to the right, and wrap below
/// the title on compact screens.
class PageHeader extends StatelessWidget {
  const PageHeader({
    required this.title,
    this.eyebrow,
    this.subtitle,
    this.icon,
    this.actions = const [],
    super.key,
  });

  final String title;
  final String? eyebrow;
  final String? subtitle;
  final IconData? icon;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final size = context.screenSizeClass;
    final copy = _HeaderCopy(
      title: title,
      eyebrow: eyebrow,
      subtitle: subtitle,
      icon: icon,
      size: size,
    );
    if (actions.isEmpty) return copy;
    Wrap buildButtons(WrapAlignment alignment) => Wrap(
      alignment: alignment,
      runAlignment: alignment,
      spacing: 9,
      runSpacing: 9,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: actions,
    );
    if (size == ScreenSize.compact) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [copy, buildButtons(WrapAlignment.start)],
      );
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        final scaledBreak = MediaQuery.textScalerOf(context).scale(420);
        if (constraints.maxWidth < scaledBreak) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [copy, buildButtons(WrapAlignment.start)],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 20,
          children: [
            Expanded(child: copy),
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: constraints.maxWidth * 0.5),
              child: buildButtons(WrapAlignment.end),
            ),
          ],
        );
      },
    );
  }
}

class _HeaderCopy extends StatelessWidget {
  const _HeaderCopy({
    required this.title,
    required this.eyebrow,
    required this.subtitle,
    required this.icon,
    required this.size,
  });

  final String title;
  final String? eyebrow;
  final String? subtitle;
  final IconData? icon;
  final ScreenSize size;

  @override
  Widget build(BuildContext context) {
    final eyebrow = this.eyebrow;
    final subtitle = this.subtitle;
    final icon = this.icon;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (eyebrow != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              spacing: 7,
              children: [
                if (icon != null)
                  ExcludeSemantics(
                    child: Icon(
                      icon,
                      size: 14,
                      color: context.colorScheme.primary,
                    ),
                  ),
                Expanded(
                  child: Text(
                    eyebrow.toUpperCase(),
                    style: context.textTheme.labelSmall?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.1,
                    ),
                  ),
                ),
              ],
            ),
          ),
        Semantics(
          header: true,
          child: Text(
            title,
            style: AppTypography.pageTitle(size).copyWith(
              color: context.colorScheme.onSurface,
            ),
          ),
        ),
        if (subtitle != null)
          Padding(
            padding: const EdgeInsets.only(top: 7),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Text(
                subtitle,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
