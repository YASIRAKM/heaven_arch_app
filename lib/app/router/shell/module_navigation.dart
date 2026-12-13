import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/router/app_navigation.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';

/// All visible module sections rendered as a unified vertical directory under
/// the extended rail on Web/Desktop so every feature is reachable in one click
/// from any screen.
class ModuleNavList extends StatelessWidget {
  const ModuleNavList({
    required this.sections,
    required this.location,
    required this.onSelected,
    super.key,
  });

  final List<NavSectionGroup> sections;
  final String location;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return SizedBox(
      width: 240,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Divider(height: 20),
            for (var s = 0; s < sections.length; s++) ...[
              Padding(
                padding: EdgeInsets.fromLTRB(12, s == 0 ? 0 : 12, 12, 4),
                child: Text(
                  sections[s].heading,
                  style: context.textTheme.labelSmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                    letterSpacing: 0.6,
                  ),
                ),
              ),
              for (final item in sections[s].items)
                _NavTile(
                  item: item,
                  active: item.isActiveAt(location),
                  onTap: () => onSelected(item.path),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  const _NavTile({
    required this.item,
    required this.active,
    required this.onTap,
  });

  final NavFeatureItem item;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return ListTile(
      key: ValueKey(item.path),
      dense: true,
      visualDensity: const VisualDensity(vertical: -2),
      selected: active,
      selectedTileColor: scheme.secondaryContainer,
      selectedColor: scheme.onSecondaryContainer,
      iconColor: active ? scheme.primary : scheme.onSurfaceVariant,
      textColor: scheme.onSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
      leading: Icon(item.icon, size: 16),
      title: Text(
        item.label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      onTap: onTap,
    );
  }
}

/// The destination's modules as a horizontal chip strip on compact and
/// medium screens, as the prototype's `.compact-module-nav`.
class ModuleNavStrip extends StatelessWidget {
  const ModuleNavStrip({
    required this.label,
    required this.items,
    required this.location,
    required this.onSelected,
    super.key,
  });

  final String label;
  final List<ModuleNavItem> items;
  final String location;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: label,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Row(
          spacing: 8,
          children: [
            for (final item in items)
              ChoiceChip(
                key: ValueKey(item.path),
                showCheckmark: false,
                avatar: Icon(item.icon, size: 15),
                label: Text(item.label),
                selected: item.isActiveAt(location),
                onSelected: (_) => onSelected(item.path),
              ),
          ],
        ),
      ),
    );
  }
}
