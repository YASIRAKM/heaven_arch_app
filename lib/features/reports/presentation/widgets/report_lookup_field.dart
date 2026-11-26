import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_lookup.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_labels.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Everything one report filter picker shows: its list, the selection and
/// what to do on change, search or retry. The page builds one per filter.
@immutable
final class ReportPickerData {
  const ReportPickerData({
    required this.kind,
    required this.options,
    required this.selectedId,
    required this.isRequired,
    required this.onChanged,
    required this.onSearch,
    required this.onRetry,
  });

  final ReportLookupKind kind;

  /// The server's matches for the current search text.
  final AsyncValue<ReportLookupResult> options;
  final String? selectedId;

  /// The report cannot run without it, so there is no "All" choice.
  final bool isRequired;
  final ValueChanged<String?> onChanged;

  /// The typed text, debounced. The page sends it to the server as
  /// `search`, so records beyond the first page can be found.
  final ValueChanged<String> onSearch;
  final VoidCallback onRetry;
}

/// A searchable picker for one report filter (client, project, vendor, ...).
///
/// Typing narrows the loaded list at once and, after a short pause, asks the
/// server for matches. While a search runs the last list stays on screen, so
/// the text field keeps its focus and text.
class ReportLookupField extends StatefulWidget {
  const ReportLookupField({required this.data, super.key});

  final ReportPickerData data;

  /// How long typing must pause before the server is asked.
  static const debounce = Duration(milliseconds: 350);

  @override
  State<ReportLookupField> createState() => _ReportLookupFieldState();
}

class _ReportLookupFieldState extends State<ReportLookupField> {
  final _text = TextEditingController();
  Timer? _debounce;
  ReportLookupResult? _last;

  /// The labels the menu shows. Text equal to one of them was put there by
  /// the menu (a selection or a keyboard highlight), not typed, so it is not
  /// searched.
  Set<String> _entryLabels = const {};
  String _lastSearch = '';

  /// The "no filter" entry. Menu entries cannot be null reliably, so the
  /// empty string stands for "all".
  static const all = '';

  @override
  void initState() {
    super.initState();
    _last = widget.data.options.value;
    _text.addListener(_onTextChanged);
  }

  @override
  void didUpdateWidget(ReportLookupField oldWidget) {
    super.didUpdateWidget(oldWidget);
    final loaded = widget.data.options.value;
    if (loaded != null) _last = loaded;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _text
      ..removeListener(_onTextChanged)
      ..dispose();
    super.dispose();
  }

  void _onTextChanged() {
    final text = _text.text.trim();
    if (_entryLabels.contains(_text.text) || text == _lastSearch) {
      _debounce?.cancel();
      return;
    }
    _debounce?.cancel();
    _debounce = Timer(ReportLookupField.debounce, () => _search(text));
  }

  void _search(String text) {
    _debounce?.cancel();
    if (text == _lastSearch) return;
    _lastSearch = text;
    widget.data.onSearch(text);
  }

  void _onSelected(String? id) {
    // "All" ends the search, so the full list comes back.
    if (id == null) _search('');
    widget.data.onChanged(id);
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    final options = data.options;
    final shown = options.value ?? _last;
    if (shown == null) {
      if (options.hasError) {
        return _LookupProblem(
          label: data.kind.pickerLabel,
          message: asyncErrorMessage(options.error),
          onRetry: isRetryable(options.error) ? data.onRetry : null,
        );
      }
      return _LookupProblem(
        label: data.kind.pickerLabel,
        message: 'Loading choices',
      );
    }
    final entries = _entries(data, shown.options);
    _entryLabels = {for (final e in entries) e.label};
    final error = options.hasError && !options.isLoading ? options.error : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        _LookupMenu(
          data: data,
          entries: entries,
          controller: _text,
          onSelected: _onSelected,
        ),
        if (error != null)
          _LookupSearchError(
            message: asyncErrorMessage(error),
            onRetry: isRetryable(error) ? data.onRetry : null,
          )
        else
          _LookupHint(
            text: lookupHint(
              shown,
              searching: options.isLoading,
              hasSearch: _lastSearch.isNotEmpty,
            ),
          ),
      ],
    );
  }

  static List<DropdownMenuEntry<String>> _entries(
    ReportPickerData data,
    List<ReportLookupOption> options,
  ) {
    final selected = data.selectedId;
    final unknownSelection =
        selected != null && !options.any((o) => o.id == selected)
        ? selected
        : null;
    return [
      if (!data.isRequired)
        DropdownMenuEntry(value: all, label: data.kind.allLabel),
      for (final option in options)
        DropdownMenuEntry(value: option.id, label: lookupOptionLabel(option)),
      // A deep link may name a record the current list does not hold.
      if (unknownSelection != null)
        DropdownMenuEntry(
          value: unknownSelection,
          label: 'Selected ${data.kind.label.toLowerCase()}',
        ),
    ];
  }
}

/// The line under a picker: a search in progress, or how much of a long
/// list is shown. Null when the whole list is on screen.
@visibleForTesting
String? lookupHint(
  ReportLookupResult result, {
  required bool searching,
  required bool hasSearch,
}) {
  if (searching) return 'Searching…';
  if (!result.isPartial) return null;
  final shown = result.options.length;
  final total = result.totalCount;
  return hasSearch
      ? 'Showing the first $shown of $total matches. Type more to narrow.'
      : 'Showing the first $shown of $total. Type to search them all.';
}

/// A menu entry's text: name, an archived mark, then the detail.
@visibleForTesting
String lookupOptionLabel(ReportLookupOption option) {
  final name = option.isArchived ? '${option.label} (archived)' : option.label;
  final detail = option.detail;
  return detail == null ? name : '$name · $detail';
}

class _LookupMenu extends StatelessWidget {
  const _LookupMenu({
    required this.data,
    required this.entries,
    required this.controller,
    required this.onSelected,
  });

  final ReportPickerData data;
  final List<DropdownMenuEntry<String>> entries;
  final TextEditingController controller;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) {
    final kind = data.kind;
    final selected = data.selectedId;
    final noun = kind.label.toLowerCase();
    const all = _ReportLookupFieldState.all;
    return DropdownMenu<String>(
      // A new selection rebuilds the menu with its new initial value. New
      // search results do not, so the typed text stays.
      key: ValueKey('${kind.name}:${selected ?? all}'),
      controller: controller,
      label: Text(
        data.isRequired ? '${kind.pickerLabel} (required)' : kind.pickerLabel,
      ),
      initialSelection: selected ?? (data.isRequired ? null : all),
      hintText: 'Search or choose a $noun',
      helperText: data.isRequired && selected == null
          ? 'This report needs a $noun'
          : null,
      expandedInsets: EdgeInsets.zero,
      enableFilter: true,
      requestFocusOnTap: true,
      menuHeight: 320,
      leadingIcon: const Icon(LucideIcons.listFilter, size: 16),
      dropdownMenuEntries: entries,
      onSelected: (value) =>
          onSelected(value == null || value == all ? null : value),
    );
  }
}

class _LookupHint extends StatelessWidget {
  const _LookupHint({required this.text});

  final String? text;

  @override
  Widget build(BuildContext context) {
    final text = this.text;
    if (text == null) return const SizedBox.shrink();
    return Semantics(
      liveRegion: true,
      child: Text(
        text,
        style: context.textTheme.bodySmall?.copyWith(
          color: context.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _LookupSearchError extends StatelessWidget {
  const _LookupSearchError({required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final onRetry = this.onRetry;
    return Row(
      children: [
        Expanded(
          child: Semantics(
            liveRegion: true,
            child: Text(
              'Search failed: $message',
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colorScheme.error,
              ),
            ),
          ),
        ),
        if (onRetry != null)
          TextButton(onPressed: onRetry, child: const Text('Try again')),
      ],
    );
  }
}

class _LookupProblem extends StatelessWidget {
  const _LookupProblem({
    required this.label,
    required this.message,
    this.onRetry,
  });

  final String label;
  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final onRetry = this.onRetry;
    return InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        enabled: false,
        border: const OutlineInputBorder(),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              message,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.bodySmall,
            ),
          ),
          if (onRetry != null)
            IconButton(
              onPressed: onRetry,
              tooltip: 'Load $label choices again',
              icon: const Icon(LucideIcons.rotateCw, size: 16),
            ),
        ],
      ),
    );
  }
}
