import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/shared/search/global_search_controller.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The shell's workspace search. Its text lives in
/// [globalSearchControllerProvider] so module pages can filter by it.
class GlobalSearchField extends ConsumerStatefulWidget {
  const GlobalSearchField({required this.focusNode, super.key});

  final FocusNode focusNode;

  @override
  ConsumerState<GlobalSearchField> createState() => _GlobalSearchFieldState();
}

class _GlobalSearchFieldState extends ConsumerState<GlobalSearchField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: ref.read(globalSearchControllerProvider),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(globalSearchControllerProvider, (_, next) {
      if (_controller.text != next) _controller.text = next;
    });
    final hasText = ref.watch(
      globalSearchControllerProvider.select((query) => query.isNotEmpty),
    );
    final search = ref.read(globalSearchControllerProvider.notifier);
    return TextField(
      controller: _controller,
      focusNode: widget.focusNode,
      textInputAction: TextInputAction.search,
      onChanged: search.update,
      decoration: InputDecoration(
        isDense: true,
        hintText: 'Search projects, clients, or anything…',
        labelText: 'Search the workspace',
        floatingLabelBehavior: FloatingLabelBehavior.never,
        prefixIcon: const Icon(LucideIcons.search, size: 17),
        suffixIcon: hasText
            ? IconButton(
                tooltip: 'Clear search',
                icon: const Icon(LucideIcons.x, size: 16),
                onPressed: search.clear,
              )
            : null,
      ),
    );
  }
}
