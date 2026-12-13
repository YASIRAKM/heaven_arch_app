import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/app_navigation.dart';
import 'package:heavens_architecture/app/theme/app_layout.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/shared/widgets/empty_state.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Opens the searchable All Features quick-jump dialog for the signed-in role.
Future<void> showAllFeaturesDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (_) => const AllFeaturesDialog(),
  );
}

/// Modal launcher listing every feature visible to the current role, with
/// live filtering so mobile, tablet and desktop users can jump anywhere in
/// one step.
class AllFeaturesDialog extends ConsumerStatefulWidget {
  const AllFeaturesDialog({super.key});

  @override
  ConsumerState<AllFeaturesDialog> createState() => _AllFeaturesDialogState();
}

class _AllFeaturesDialogState extends ConsumerState<AllFeaturesDialog> {
  final _queryController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  void _navigate(String path) {
    Navigator.of(context).pop();
    context.go(path);
  }

  List<NavSectionGroup> _filterSections(List<NavSectionGroup> sections) {
    final trimmed = _query.trim().toLowerCase();
    if (trimmed.isEmpty) return sections;
    return [
      for (final section in sections)
        if (_matchingItems(section.items, trimmed) case final matched
            when matched.isNotEmpty)
          NavSectionGroup(heading: section.heading, items: matched),
    ];
  }

  List<NavFeatureItem> _matchingItems(
    List<NavFeatureItem> items,
    String query,
  ) => [
    for (final item in items)
      if (item.label.toLowerCase().contains(query) ||
          item.description.toLowerCase().contains(query))
        item,
  ];

  @override
  Widget build(BuildContext context) {
    final role = ref.watch(currentUserRoleProvider);
    final sections = _filterSections(AppNavigation.allSectionsFor(role));
    final firstMatch = sections.isEmpty
        ? null
        : sections.first.items.firstOrNull;
    final scheme = context.colorScheme;

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 680, maxHeight: 620),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 14,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'All features',
                      style: context.textTheme.titleMedium,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close',
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(LucideIcons.x, size: 18),
                  ),
                ],
              ),
              TextField(
                controller: _queryController,
                autofocus: true,
                textInputAction: TextInputAction.go,
                onChanged: (value) => setState(() => _query = value),
                onSubmitted: (_) {
                  if (firstMatch != null) _navigate(firstMatch.path);
                },
                decoration: InputDecoration(
                  isDense: true,
                  hintText: 'Jump to module (e.g. bills, payroll, vendors)…',
                  prefixIcon: const Icon(LucideIcons.search, size: 17),
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          tooltip: 'Clear filter',
                          icon: const Icon(LucideIcons.x, size: 16),
                          onPressed: () {
                            _queryController.clear();
                            setState(() => _query = '');
                          },
                        )
                      : null,
                ),
              ),
              Expanded(
                child: sections.isEmpty
                    ? const Center(
                        child: EmptyState(
                          icon: LucideIcons.searchX,
                          title: 'No matching features',
                          message: 'Try a different module or keyword.',
                        ),
                      )
                    : ListView(
                        children: [
                          for (var s = 0; s < sections.length; s++) ...[
                            if (s > 0) const SizedBox(height: 16),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Text(
                                sections[s].heading,
                                style: context.textTheme.labelSmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                  letterSpacing: 0.7,
                                ),
                              ),
                            ),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                for (final item in sections[s].items)
                                  SizedBox(
                                    width: 200,
                                    child: Material(
                                      color: scheme.surfaceContainerLowest,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          AppLayout.radiusCard,
                                        ),
                                        side: BorderSide(
                                          color: scheme.outlineVariant,
                                        ),
                                      ),
                                      child: InkWell(
                                        borderRadius: BorderRadius.circular(
                                          AppLayout.radiusCard,
                                        ),
                                        onTap: () => _navigate(item.path),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 10,
                                          ),
                                          child: Row(
                                            spacing: 10,
                                            children: [
                                              Icon(
                                                item.icon,
                                                size: 16,
                                                color: scheme.primary,
                                              ),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      item.label,
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: context
                                                          .textTheme
                                                          .labelLarge,
                                                    ),
                                                    if (item
                                                        .description
                                                        .isNotEmpty)
                                                      Text(
                                                        item.description,
                                                        maxLines: 1,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: context
                                                            .textTheme
                                                            .bodySmall
                                                            ?.copyWith(
                                                              color: scheme
                                                                  .onSurfaceVariant,
                                                            ),
                                                      ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
