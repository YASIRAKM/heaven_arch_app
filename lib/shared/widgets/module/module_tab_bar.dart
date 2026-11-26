import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_layout.dart';
import 'package:heavens_architecture/app/theme/app_tokens.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

/// [segmented] is the module view switcher (`.module-view-switcher`);
/// [underline] is the project workspace tab row (`.workspace-tabs`).
enum ModuleTabStyle { segmented, underline }

/// A row of mutually exclusive tabs that scrolls sideways when it does not
/// fit. Driven by a [ModuleOptionSet], so the selected tab can come from the
/// route and survive a web refresh.
class ModuleTabBar extends StatelessWidget {
  const ModuleTabBar({
    required this.options,
    this.style = ModuleTabStyle.segmented,
    this.semanticLabel,
    super.key,
  });

  final ModuleOptionSet<Object?> options;
  final ModuleTabStyle style;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final selected = options.selectedIndex;
    final scheme = context.colorScheme;
    final tabs = Row(
      mainAxisSize: MainAxisSize.min,
      spacing: style == ModuleTabStyle.segmented ? 4 : 12,
      children: [
        for (final (index, option) in options.options.indexed)
          _Tab(
            key: ValueKey(option.label),
            label: option.label,
            count: option.count,
            selected: index == selected,
            style: style,
            onTap: () => options.selectAt(index),
          ),
      ],
    );
    final decoration = switch (style) {
      ModuleTabStyle.segmented => BoxDecoration(
        color: scheme.surface,
        border: Border.all(color: scheme.outlineVariant),
        borderRadius: BorderRadius.circular(AppLayout.radiusCallout),
      ),
      ModuleTabStyle.underline => BoxDecoration(
        border: Border(bottom: BorderSide(color: scheme.outlineVariant)),
      ),
    };
    return Semantics(
      container: true,
      label: semanticLabel,
      child: Align(
        alignment: Alignment.centerLeft,
        child: DecoratedBox(
          decoration: decoration,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: style == ModuleTabStyle.segmented
                ? const EdgeInsets.all(4)
                : EdgeInsets.zero,
            child: tabs,
          ),
        ),
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({
    required this.label,
    required this.count,
    required this.selected,
    required this.style,
    required this.onTap,
    super.key,
  });

  final String label;
  final int? count;
  final bool selected;
  final ModuleTabStyle style;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final tokens = context.tokens;
    final segmented = style == ModuleTabStyle.segmented;
    final foreground = selected
        ? (segmented ? tokens.accentStrong : scheme.primary)
        : scheme.onSurfaceVariant;
    final count = this.count;
    return Semantics(
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(segmented ? 6 : 0),
        child: Container(
          constraints: BoxConstraints(minHeight: segmented ? 40 : 48),
          padding: EdgeInsets.symmetric(horizontal: segmented ? 12 : 9),
          decoration: BoxDecoration(
            color: segmented && selected ? tokens.surfaceSelected : null,
            borderRadius: segmented ? BorderRadius.circular(6) : null,
            border: !segmented && selected
                ? Border(bottom: BorderSide(color: scheme.primary, width: 2))
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 6,
            children: [
              Text(
                label,
                style: context.textTheme.labelMedium?.copyWith(
                  color: foreground,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (count != null) _CountBadge(count: count),
            ],
          ),
        ),
      ),
    );
  }
}

class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(
        color: tokens.warningSoft,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        '$count',
        style: context.textTheme.labelSmall?.copyWith(color: tokens.warning),
      ),
    );
  }
}
