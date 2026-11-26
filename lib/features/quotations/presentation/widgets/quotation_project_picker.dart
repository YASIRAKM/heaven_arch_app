import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_project.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';

/// Chooses the client-owned project whose quotations the list shows (UX §4.8:
/// "Money start selects client-owned project"). Typing filters the loaded
/// projects.
class QuotationProjectPicker extends StatelessWidget {
  const QuotationProjectPicker({
    required this.projects,
    required this.selectedProjectId,
    required this.onSelected,
    this.onRetry,
    super.key,
  });

  final AsyncValue<Paged<QuotationProject>> projects;
  final String? selectedProjectId;
  final ValueChanged<String> onSelected;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      title: 'Project',
      subtitle: 'Quotations belong to one client-owned project.',
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: _PickerBody(picker: this),
      ),
    );
  }
}

class _PickerBody extends StatelessWidget {
  const _PickerBody({required this.picker});

  final QuotationProjectPicker picker;

  @override
  Widget build(BuildContext context) {
    final projects = picker.projects;
    if (projects.hasValue) {
      return _ProjectMenu(
        page: projects.requireValue,
        selectedProjectId: picker.selectedProjectId,
        onSelected: picker.onSelected,
      );
    }
    if (projects.hasError) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          Callout(
            message: asyncErrorMessage(projects.error),
            tone: CalloutTone.danger,
          ),
          if (picker.onRetry != null && isRetryable(projects.error))
            OutlinedButton(
              onPressed: picker.onRetry,
              child: const Text('Try again'),
            ),
        ],
      );
    }
    return const LinearProgressIndicator(semanticsLabel: 'Loading projects');
  }
}

class _ProjectMenu extends StatelessWidget {
  const _ProjectMenu({
    required this.page,
    required this.selectedProjectId,
    required this.onSelected,
  });

  final Paged<QuotationProject> page;
  final String? selectedProjectId;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    if (page.items.isEmpty) {
      return Text(
        'No projects yet. Add a project under a client first.',
        style: context.textTheme.bodyMedium?.copyWith(
          color: context.colorScheme.onSurfaceVariant,
        ),
      );
    }
    final selected = page.items.any((p) => p.id == selectedProjectId)
        ? selectedProjectId
        : null;
    final truncated = page.totalCount > page.items.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        DropdownMenu<String>(
          // A new selection from the URL rebuilds the menu with it.
          key: ValueKey(selected),
          initialSelection: selected,
          label: const Text('Project'),
          hintText: 'Choose a project',
          enableFilter: true,
          requestFocusOnTap: true,
          expandedInsets: EdgeInsets.zero,
          onSelected: (id) {
            if (id != null) onSelected(id);
          },
          dropdownMenuEntries: [
            for (final project in page.items)
              DropdownMenuEntry<String>(
                value: project.id,
                label: [
                  project.name,
                  project.clientName,
                  if (project.isClosed) 'Closed',
                ].join(' · '),
              ),
          ],
        ),
        if (truncated)
          Text(
            'Showing the first ${page.items.length} of ${page.totalCount} '
            'projects.',
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}
