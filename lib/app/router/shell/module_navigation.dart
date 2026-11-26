import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/router/app_navigation.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';

/// The destination's modules as a vertical list under the extended rail, as
/// the prototype's desktop `.nested-navigation`.
class ModuleNavList extends StatelessWidget {
  const ModuleNavList({
    required this.heading,
    required this.items,
    required this.location,
    required this.onSelected,
    super.key,
  });

  final String heading;
  final List<ModuleNavItem> items;
  final String location;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 240,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Divider(height: 24),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 4),
              child: Text(
                heading,
                style: context.textTheme.labelSmall?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            for (final item in items)
              ListTile(
                key: ValueKey(item.path),
                dense: true,
                selected: item.isActiveAt(location),
                selectedTileColor: context.colorScheme.secondaryContainer,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
                leading: Icon(item.icon, size: 16),
                title: Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () => onSelected(item.path),
              ),
          ],
        ),
      ),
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
