import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/clients/presentation/widgets/client_status_style.dart';
import 'package:heavens_architecture/features/clients/presentation/widgets/project_display.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/empty_state.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// "Owned projects" on a client profile: only this client's projects, one
/// page at a time, each opening its project workspace.
///
/// It sits inside the profile's scroll view, so a page (at most the API's
/// page size) is laid out as a column with paging controls below.
class OwnedProjectsCard extends StatelessWidget {
  const OwnedProjectsCard({
    required this.projects,
    required this.addProject,
    required this.isArchived,
    required this.onOpenProject,
    required this.onPageChanged,
    required this.onRetry,
    super.key,
  });

  final AsyncValue<Paged<Project>> projects;

  /// "Add project", disabled with a reason when not allowed.
  final ModuleAction addProject;
  final bool isArchived;
  final ValueChanged<Project> onOpenProject;
  final ValueChanged<int> onPageChanged;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      title: 'Owned projects',
      subtitle: 'Each project has one client owner',
      trailing: ModuleActionButton(
        action: ModuleAction(
          label: addProject.label,
          icon: LucideIcons.arrowRight,
          emphasis: ModuleActionEmphasis.quiet,
          onPressed: addProject.onPressed,
          disabledReason: addProject.disabledReason,
        ),
      ),
      child: AsyncValueView<Paged<Project>>(
        value: projects,
        onRetry: onRetry,
        data: (context, page, status) => page.isEmpty
            ? EmptyState(
                icon: LucideIcons.filePlus2,
                title: 'No owned projects yet',
                message: isArchived
                    ? 'An active client is required before a project can be '
                          'created.'
                    : 'Start a project from this profile so the owner stays '
                          'visible.',
              )
            : _ProjectList(
                page: page,
                isRefreshing: status.isRefreshing,
                onOpenProject: onOpenProject,
                onPageChanged: onPageChanged,
              ),
      ),
    );
  }
}

class _ProjectList extends StatelessWidget {
  const _ProjectList({
    required this.page,
    required this.isRefreshing,
    required this.onOpenProject,
    required this.onPageChanged,
  });

  final Paged<Project> page;
  final bool isRefreshing;
  final ValueChanged<Project> onOpenProject;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (isRefreshing)
          const LinearProgressIndicator(
            minHeight: 2,
            semanticsLabel: 'Loading',
          ),
        for (final project in page.items)
          _ProjectRow(
            key: ValueKey(project.id),
            project: project,
            onTap: () => onOpenProject(project),
          ),
        if (page.totalPages > 1)
          _Pager(page: page, onPageChanged: onPageChanged),
      ],
    );
  }
}

class _ProjectRow extends StatelessWidget {
  const _ProjectRow({required this.project, required this.onTap, super.key});

  final Project project;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    return Semantics(
      button: true,
      label: 'Open workspace for ${project.name}',
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
            child: Row(
              spacing: 12,
              children: [
                Icon(
                  LucideIcons.building2,
                  size: 18,
                  color: context.colorScheme.primary,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 2,
                    children: [
                      Text(
                        project.name,
                        style: textTheme.titleSmall,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        ownedProjectSummary(project),
                        style: textTheme.bodySmall,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      StatusBadge(
                        label: project.statusLabel,
                        tone: project.statusTone,
                      ),
                    ],
                  ),
                ),
                const Icon(LucideIcons.arrowRight, size: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Pager extends StatelessWidget {
  const _Pager({required this.page, required this.onPageChanged});

  final Paged<Project> page;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 8,
      children: [
        Text('Page ${page.page} of ${page.totalPages}'),
        TextButton(
          onPressed: page.page > 1 ? () => onPageChanged(page.page - 1) : null,
          child: const Text('Previous'),
        ),
        TextButton(
          onPressed: page.hasNextPage
              ? () => onPageChanged(page.page + 1)
              : null,
          child: const Text('Next'),
        ),
      ],
    );
  }
}
