import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/router/shell/global_search_field.dart';
import 'package:heavens_architecture/app/router/shell/theme_toggle_button.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Breadcrumb, global search and theme toggle, as the prototype's `.topbar`.
/// On compact screens search sits behind a button to keep the bar short.
class ShellTopBar extends StatelessWidget {
  const ShellTopBar({
    required this.section,
    required this.title,
    required this.size,
    required this.searchFocus,
    required this.isSearchOpen,
    required this.onToggleSearch,
    this.account,
    super.key,
  });

  final String section;
  final String title;
  final ScreenSize size;
  final FocusNode searchFocus;
  final bool isSearchOpen;
  final VoidCallback onToggleSearch;

  /// The account control, at the end of the bar.
  final Widget? account;

  @override
  Widget build(BuildContext context) {
    final compact = size == ScreenSize.compact;
    final breadcrumb = Expanded(
      child: _Breadcrumb(section: section, title: title),
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: context.colorScheme.outlineVariant),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: compact
            ? Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 8,
                children: [
                  Row(
                    children: [
                      breadcrumb,
                      IconButton(
                        tooltip: isSearchOpen ? 'Hide search' : 'Search',
                        isSelected: isSearchOpen,
                        icon: const Icon(LucideIcons.search, size: 18),
                        onPressed: onToggleSearch,
                      ),
                      const ThemeToggleButton(),
                      ?account,
                    ],
                  ),
                  if (isSearchOpen) GlobalSearchField(focusNode: searchFocus),
                ],
              )
            : Row(
                spacing: 12,
                children: [
                  breadcrumb,
                  SizedBox(
                    width: size == ScreenSize.expanded ? 340 : 240,
                    child: GlobalSearchField(focusNode: searchFocus),
                  ),
                  const ThemeToggleButton(),
                  ?account,
                ],
              ),
      ),
    );
  }
}

class _Breadcrumb extends StatelessWidget {
  const _Breadcrumb({required this.section, required this.title});

  final String section;
  final String title;

  @override
  Widget build(BuildContext context) {
    final muted = context.textTheme.bodyMedium?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    return Semantics(
      header: true,
      label: '$section, $title',
      excludeSemantics: true,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: '$section / ', style: muted),
            TextSpan(text: title, style: context.textTheme.titleSmall),
          ],
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
