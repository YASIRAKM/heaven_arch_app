import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_dialog_frame.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// One choosable project or employee, already formatted by the page.
@immutable
final class PartyOption {
  const PartyOption({
    required this.id,
    required this.title,
    this.subtitle,
    this.badge,
    this.disabledReason,
  });

  final String id;
  final String title;
  final String? subtitle;

  /// A short marker shown beside the title, such as "Inactive". The option
  /// stays choosable.
  final String? badge;

  /// Set when the party cannot be chosen, such as an inactive employee.
  final String? disabledReason;
}

/// Search and choose the project or employee an advance belongs to. Server
/// search, paged; the page binds [results] to the search provider. Search
/// text is debounced here so the page receives one change per pause.
class PartyPickerDialog extends StatefulWidget {
  const PartyPickerDialog({
    required this.title,
    required this.searchHint,
    required this.results,
    required this.onSearchChanged,
    required this.onSelected,
    required this.onPageChanged,
    required this.onRetry,
    required this.onClose,
    this.initialSearch = '',
    this.debounce = const Duration(milliseconds: 350),
    super.key,
  });

  final String title;
  final String searchHint;
  final String initialSearch;
  final AsyncValue<Paged<PartyOption>> results;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<PartyOption> onSelected;
  final ValueChanged<int> onPageChanged;
  final VoidCallback onRetry;
  final VoidCallback onClose;
  final Duration debounce;

  @override
  State<PartyPickerDialog> createState() => _PartyPickerDialogState();
}

class _PartyPickerDialogState extends State<PartyPickerDialog> {
  late final TextEditingController _search;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _search = TextEditingController(text: widget.initialSearch);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _search.dispose();
    super.dispose();
  }

  void _changed(String text) {
    _timer?.cancel();
    _timer = Timer(widget.debounce, () => widget.onSearchChanged(text.trim()));
  }

  @override
  Widget build(BuildContext context) {
    return ModuleDialogFrame(
      title: widget.title,
      maxWidth: 540,
      onClose: widget.onClose,
      actions: [
        ModuleActionButton(
          action: ModuleAction(
            label: 'Cancel',
            emphasis: ModuleActionEmphasis.quiet,
            onPressed: widget.onClose,
          ),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          TextField(
            controller: _search,
            autofocus: true,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: widget.searchHint,
              prefixIcon: const Icon(LucideIcons.search, size: 18),
            ),
            onChanged: _changed,
            onSubmitted: (text) {
              _timer?.cancel();
              widget.onSearchChanged(text.trim());
            },
          ),
          _Results(
            results: widget.results,
            onSelected: widget.onSelected,
            onPageChanged: widget.onPageChanged,
            onRetry: widget.onRetry,
          ),
        ],
      ),
    );
  }
}

class _Results extends StatelessWidget {
  const _Results({
    required this.results,
    required this.onSelected,
    required this.onPageChanged,
    required this.onRetry,
  });

  final AsyncValue<Paged<PartyOption>> results;
  final ValueChanged<PartyOption> onSelected;
  final ValueChanged<int> onPageChanged;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final value = results;
    if (value.hasValue) {
      final page = value.requireValue;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (value.isLoading)
            const LinearProgressIndicator(
              minHeight: 2,
              semanticsLabel: 'Searching',
            ),
          if (page.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Text(
                'No matches. Try another search.',
                style: context.textTheme.bodyMedium,
              ),
            )
          else
            for (final option in page.items)
              _OptionTile(
                key: ValueKey(option.id),
                option: option,
                onSelected: onSelected,
              ),
          if (page.totalPages > 1)
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  tooltip: 'Previous page',
                  onPressed: page.page > 1
                      ? () => onPageChanged(page.page - 1)
                      : null,
                  icon: const Icon(LucideIcons.chevronLeft),
                ),
                Text('Page ${page.page} of ${page.totalPages}'),
                IconButton(
                  tooltip: 'Next page',
                  onPressed: page.hasNextPage
                      ? () => onPageChanged(page.page + 1)
                      : null,
                  icon: const Icon(LucideIcons.chevronRight),
                ),
              ],
            ),
        ],
      );
    }
    if (value.hasError) {
      final error = value.error;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(asyncErrorMessage(error), style: context.textTheme.bodyMedium),
          if (isRetryable(error))
            TextButton(onPressed: onRetry, child: const Text('Try again')),
        ],
      );
    }
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 16),
      child: LinearProgressIndicator(minHeight: 2, semanticsLabel: 'Loading'),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.option,
    required this.onSelected,
    super.key,
  });

  final PartyOption option;
  final ValueChanged<PartyOption> onSelected;

  @override
  Widget build(BuildContext context) {
    final reason = option.disabledReason;
    final subtitle = [?option.subtitle, ?reason].join(' · ');
    final badge = option.badge;
    final title = Text(
      option.title,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
    return ListTile(
      enabled: reason == null,
      title: badge == null
          ? title
          : Wrap(
              spacing: 8,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                title,
                StatusBadge(label: badge, tone: StatusTone.neutral),
              ],
            ),
      subtitle: subtitle.isEmpty ? null : Text(subtitle),
      trailing: const Icon(LucideIcons.chevronRight, size: 18),
      onTap: reason == null ? () => onSelected(option) : null,
    );
  }
}
