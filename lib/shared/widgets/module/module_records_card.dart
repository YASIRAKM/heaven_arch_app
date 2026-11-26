import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/app/theme/app_layout.dart';
import 'package:heavens_architecture/app/theme/app_tokens.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/empty_state.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/records_table.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Copy for an empty list. "Nothing yet" and "no match" are separate, as the
/// UX spec requires.
@immutable
final class ModuleEmptyCopy {
  const ModuleEmptyCopy({
    this.emptyTitle = 'No records yet',
    this.emptyMessage = 'Records you add appear here.',
    this.emptyAction,
    this.noMatchTitle = 'No matching records',
    this.noMatchMessage =
        'No records match this view. Try changing the filter.',
  });

  final String emptyTitle;
  final String emptyMessage;

  /// Usually the module's primary action, such as "Add client".
  final ModuleAction? emptyAction;
  final String noMatchTitle;
  final String noMatchMessage;
}

/// The search, filter and paging state the records card shows. The feature
/// controller owns the values; the card reports changes.
@immutable
final class ModuleRecordsQuery {
  const ModuleRecordsQuery({
    this.search = '',
    this.searchHint = 'Search records',
    this.onSearchChanged,
    this.filters,
    this.isFiltered = false,
    this.onClearFilters,
    this.onPageChanged,
  });

  /// The current search text, for example restored from the URL.
  final String search;
  final String searchHint;

  /// Called on every edit. Debounce in the controller. Null hides search.
  final ValueChanged<String>? onSearchChanged;
  final ModuleOptionSet<Object?>? filters;

  /// True when search or filters narrow the list, which switches the empty
  /// copy to "no match" and offers [onClearFilters].
  final bool isFiltered;
  final VoidCallback? onClearFilters;
  final ValueChanged<int>? onPageChanged;
}

/// The records card of a module list (`.records-card`): title and count,
/// toolbar, then the table or cards for one page of [records].
class ModuleRecordsCard<T> extends StatelessWidget {
  const ModuleRecordsCard({
    required this.title,
    required this.records,
    required this.columns,
    required this.rowKey,
    this.query = const ModuleRecordsQuery(),
    this.emptyCopy = const ModuleEmptyCopy(),
    this.rowActionLabel,
    this.onRowAction,
    this.mediumLayout = RecordsMediumLayout.cards,
    this.toolbarTrailing,
    this.onRetry,
    this.nestedScroll = true,
    super.key,
  });

  final String title;
  final AsyncValue<Paged<T>> records;
  final List<RecordColumn<T>> columns;
  final Object Function(T row) rowKey;
  final ModuleRecordsQuery query;
  final ModuleEmptyCopy emptyCopy;
  final String? rowActionLabel;
  final ValueChanged<T>? onRowAction;
  final RecordsMediumLayout mediumLayout;

  /// Extra toolbar control, such as a date picker button.
  final Widget? toolbarTrailing;
  final VoidCallback? onRetry;

  /// True inside a `ModulePageFrame`.
  final bool nestedScroll;

  @override
  Widget build(BuildContext context) {
    final total = records.value?.totalCount;
    return SurfaceCard(
      title: title,
      subtitle: total == null ? null : '$total record${total == 1 ? '' : 's'}',
      fillHeight: true,
      child: Column(
        children: [
          _Toolbar(query: query, trailing: toolbarTrailing),
          Expanded(
            child: AsyncValueView<Paged<T>>(
              value: records,
              onRetry: onRetry,
              loadingMessage: 'Loading records',
              data: (context, page, status) =>
                  _RecordsBody<T>(card: this, page: page, status: status),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecordsBody<T> extends StatelessWidget {
  const _RecordsBody({
    required this.card,
    required this.page,
    required this.status,
  });

  final ModuleRecordsCard<T> card;
  final Paged<T> page;
  final RefreshStatus status;

  @override
  Widget build(BuildContext context) {
    final query = card.query;
    final copy = card.emptyCopy;
    final error = status.error;
    final Widget content;
    if (page.isEmpty) {
      final clear = query.onClearFilters;
      final emptyAction = copy.emptyAction;
      content = query.isFiltered
          ? EmptyState(
              icon: LucideIcons.searchX,
              title: copy.noMatchTitle,
              message: copy.noMatchMessage,
              action: clear == null
                  ? null
                  : OutlinedButton(
                      onPressed: clear,
                      child: const Text('Clear filters'),
                    ),
            )
          : EmptyState(
              title: copy.emptyTitle,
              message: copy.emptyMessage,
              action: emptyAction == null
                  ? null
                  : ModuleActionButton(action: emptyAction),
            );
    } else {
      content = RecordsTable<T>(
        columns: card.columns,
        rows: page.items,
        rowKey: card.rowKey,
        actionLabel: card.rowActionLabel,
        onAction: card.onRowAction,
        mediumLayout: card.mediumLayout,
        nestedScroll: card.nestedScroll,
        page: page.totalPages > 1 ? page.page : null,
        totalPages: page.totalPages > 1 ? page.totalPages : null,
        onPageChanged: query.onPageChanged,
      );
    }
    final retry = card.onRetry;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (status.isRefreshing)
          const LinearProgressIndicator(
            minHeight: 2,
            semanticsLabel: 'Refreshing records',
          ),
        if (error != null)
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: 6,
              children: [
                Callout(
                  message: asyncErrorMessage(error),
                  tone: CalloutTone.danger,
                ),
                if (retry != null)
                  TextButton(onPressed: retry, child: const Text('Try again')),
              ],
            ),
          ),
        Expanded(child: content),
      ],
    );
  }
}

class _Toolbar extends StatelessWidget {
  const _Toolbar({required this.query, required this.trailing});

  final ModuleRecordsQuery query;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final onSearch = query.onSearchChanged;
    final filters = query.filters;
    final trailing = this.trailing;
    if (onSearch == null && filters == null && trailing == null) {
      return const SizedBox.shrink();
    }
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Color.lerp(scheme.surface, scheme.surfaceContainerHigh, 0.45),
        border: Border(bottom: BorderSide(color: scheme.outlineVariant)),
      ),
      child: Wrap(
        spacing: 9,
        runSpacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          if (onSearch != null)
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
              child: _SearchField(
                initial: query.search,
                hint: query.searchHint,
                onChanged: onSearch,
              ),
            ),
          if (filters != null) _FilterChips(filters: filters),
          ?trailing,
        ],
      ),
    );
  }
}

class _SearchField extends StatefulWidget {
  const _SearchField({
    required this.initial,
    required this.hint,
    required this.onChanged,
  });

  final String initial;
  final String hint;
  final ValueChanged<String> onChanged;

  @override
  State<_SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<_SearchField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initial);
  }

  @override
  void didUpdateWidget(_SearchField oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Follow an outside reset, such as "Clear filters", without fighting
    // the user's typing.
    if (widget.initial != oldWidget.initial &&
        widget.initial != _controller.text) {
      _controller.text = widget.initial;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _clear() {
    _controller.clear();
    widget.onChanged('');
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      onChanged: (value) {
        setState(() {});
        widget.onChanged(value);
      },
      textInputAction: TextInputAction.search,
      style: context.textTheme.bodyMedium,
      decoration: InputDecoration(
        isDense: true,
        hintText: widget.hint,
        prefixIcon: const Icon(LucideIcons.search, size: 16),
        suffixIcon: _controller.text.isEmpty
            ? null
            : IconButton(
                tooltip: 'Clear search',
                icon: const Icon(LucideIcons.x, size: 16),
                onPressed: _clear,
              ),
      ),
    );
  }
}

class _FilterChips extends StatelessWidget {
  const _FilterChips({required this.filters});

  final ModuleOptionSet<Object?> filters;

  @override
  Widget build(BuildContext context) {
    final selected = filters.selectedIndex;
    return Semantics(
      container: true,
      label: 'Filter records',
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            for (final (index, option) in filters.options.indexed)
              ChoiceChip(
                key: ValueKey('filter-${option.label}'),
                label: Text(option.label),
                selected: index == selected,
                selectedColor: context.tokens.surfaceSelected,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppLayout.radiusControl),
                ),
                onSelected: (_) => filters.selectAt(index),
              ),
          ],
        ),
      ),
    );
  }
}
