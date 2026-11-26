import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/advances/presentation/widgets/advance_labels.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';

/// The flow selector shared by both Advances views (React `views`).
ModuleOptionSet<AdvanceFlow> advanceFlowOptions({
  required AdvanceFlow selected,
  required ValueChanged<AdvanceFlow> onChanged,
}) => ModuleOptionSet<AdvanceFlow>(
  options: [
    for (final flow in AdvanceFlow.values)
      ModuleOption(value: flow, label: flow.label),
  ],
  selected: selected,
  onChanged: onChanged,
);

/// The advances endpoints return whole, unpaged lists; the records card
/// shows them as one page. [keep] narrows by the chosen status filter.
AsyncValue<Paged<T>> singlePage<T>(
  AsyncValue<List<T>>? list,
  bool Function(T item) keep,
) {
  if (list == null) return AsyncData(Paged<T>.empty());
  return list.whenData((items) {
    final kept = items.where(keep).toList(growable: false);
    return Paged<T>(
      items: kept,
      page: 1,
      pageSize: kept.isEmpty ? PageRequest.defaultPageSize : kept.length,
      totalCount: kept.length,
      totalPages: kept.isEmpty ? 0 : 1,
    );
  });
}

/// The selected project or employee of a flow, with the action that
/// changes it. Every record below belongs to this one party.
class AdvancePartyPanel extends StatelessWidget {
  const AdvancePartyPanel({
    required this.title,
    required this.emptyMessage,
    required this.chooseAction,
    this.name,
    this.details = const [],
    this.links = const [],
    super.key,
  });

  final String title;

  /// Null until a party is chosen.
  final String? name;

  /// Secondary lines such as the client owner or status.
  final List<String> details;
  final String emptyMessage;
  final ModuleAction chooseAction;

  /// Source links, such as the project ledger.
  final List<ModuleAction> links;

  @override
  Widget build(BuildContext context) {
    final name = this.name;
    return SurfaceCard(
      title: title,
      trailing: ModuleActionButton(action: chooseAction),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 6,
        children: [
          if (name == null)
            Text(
              emptyMessage,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            )
          else ...[
            Text(
              name,
              style: context.textTheme.titleMedium,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            for (final line in details)
              Text(
                line,
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
          ],
          if (links.isNotEmpty)
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final link in links) ModuleActionButton(action: link),
              ],
            ),
        ],
      ),
    );
  }
}
