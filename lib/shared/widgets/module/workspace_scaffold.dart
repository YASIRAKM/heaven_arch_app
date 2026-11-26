import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_layout.dart';
import 'package:heavens_architecture/app/theme/app_tokens.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';
import 'package:heavens_architecture/shared/widgets/module/module_page_frame.dart';
import 'package:heavens_architecture/shared/widgets/module/module_tab_bar.dart';
import 'package:heavens_architecture/shared/widgets/page_header.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// One item of the workspace meta line, such as the client owner (a link
/// back to the client profile), the category or the site.
@immutable
final class WorkspaceMetaItem {
  const WorkspaceMetaItem({required this.text, this.onTap});

  final String text;
  final VoidCallback? onTap;
}

/// A record workspace with route-driven tabs (React `ProjectWorkspace`):
/// context header, actions, quick action strip, tabs and the tab body.
///
/// [tabs] takes its `selected` value from the `:tab` path parameter and
/// navigates in `onChanged`, so each tab is deep-linkable. The [body] is
/// bounded: give it a `ModuleSectionList` or a `ModuleRecordsCard`.
class WorkspaceScaffold extends StatelessWidget {
  const WorkspaceScaffold({
    required this.title,
    required this.tabs,
    required this.body,
    this.eyebrow,
    this.meta = const [],
    this.status,
    this.subtitle,
    this.actions = const [],
    this.moreActions = const [],
    this.quickActions = const [],
    super.key,
  });

  final String title;

  /// Context crumb, such as "Project workspace · Northstar Homes".
  final String? eyebrow;
  final List<WorkspaceMetaItem> meta;

  /// Usually a `StatusBadge`, at the end of the meta line.
  final Widget? status;
  final String? subtitle;
  final List<ModuleAction> actions;

  /// Listed under a "More actions" menu button.
  final List<ModuleAction> moreActions;

  /// The quick action strip under the header (`.project-action-strip`).
  final List<ModuleAction> quickActions;
  final ModuleOptionSet<Object?> tabs;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    final subtitle = this.subtitle;
    return ModulePageFrame(
      header: [
        PageHeader(
          title: title,
          eyebrow: eyebrow,
          actions: [
            for (final action in actions) ModuleActionButton(action: action),
            if (moreActions.isNotEmpty) _MoreActions(actions: moreActions),
          ],
        ),
        if (meta.isNotEmpty || status != null)
          _MetaLine(items: meta, status: status),
        if (subtitle != null)
          Text(
            subtitle,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        if (quickActions.isNotEmpty) _QuickActions(actions: quickActions),
      ],
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ModuleTabBar(
            options: tabs,
            style: ModuleTabStyle.underline,
            semanticLabel: '$title sections',
          ),
          Expanded(child: body),
        ],
      ),
    );
  }
}

class _MetaLine extends StatelessWidget {
  const _MetaLine({required this.items, required this.status});

  final List<WorkspaceMetaItem> items;
  final Widget? status;

  @override
  Widget build(BuildContext context) {
    final style = context.textTheme.bodySmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    final status = this.status;
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (final (index, item) in items.indexed) ...[
          if (index > 0) ExcludeSemantics(child: Text('·', style: style)),
          if (item.onTap case final onTap?)
            TextButton(onPressed: onTap, child: Text(item.text))
          else
            Text(item.text, style: style),
        ],
        ?status,
      ],
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions({required this.actions});

  final List<ModuleAction> actions;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: 'Quick actions',
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          spacing: 8,
          children: [
            for (final action in actions) _QuickActionButton(action: action),
          ],
        ),
      ),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  const _QuickActionButton({required this.action});

  final ModuleAction action;

  @override
  Widget build(BuildContext context) {
    final button = OutlinedButton.icon(
      onPressed: action.onPressed,
      icon: Icon(action.icon ?? LucideIcons.plus, size: 15),
      label: Text(action.label),
      style: OutlinedButton.styleFrom(
        backgroundColor: action.emphasis == ModuleActionEmphasis.primary
            ? context.tokens.surfaceSelected
            : context.colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppLayout.radiusControl),
        ),
      ),
    );
    final reason = action.disabledReason;
    if (action.enabled || reason == null) return button;
    return Tooltip(message: reason, child: button);
  }
}

class _MoreActions extends StatelessWidget {
  const _MoreActions({required this.actions});

  final List<ModuleAction> actions;

  @override
  Widget build(BuildContext context) {
    return MenuAnchor(
      menuChildren: [
        for (final action in actions)
          MenuItemButton(
            onPressed: action.onPressed,
            leadingIcon: action.icon == null
                ? null
                : Icon(action.icon, size: 16),
            child: Text(action.label),
          ),
      ],
      builder: (context, controller, _) => OutlinedButton.icon(
        onPressed: () =>
            controller.isOpen ? controller.close() : controller.open(),
        icon: const Icon(LucideIcons.chevronDown, size: 15),
        label: const Text('More actions'),
      ),
    );
  }
}
