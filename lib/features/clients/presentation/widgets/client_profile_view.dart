import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/presentation/models/client_profile_actions.dart';
import 'package:heavens_architecture/features/clients/presentation/widgets/client_status_style.dart';
import 'package:heavens_architecture/features/clients/presentation/widgets/owned_projects_card.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:heavens_architecture/shared/widgets/module/profile_summary_card.dart';
import 'package:heavens_architecture/shared/widgets/module/record_detail_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The client profile (React `ClientProfile`): identity and contact, notes,
/// and only this client's projects.
///
/// A View: data and callbacks only. Write actions are enabled only when
/// [canManage] and the client is active; otherwise they show why.
class ClientProfileView extends StatelessWidget {
  const ClientProfileView({
    required this.client,
    required this.projects,
    required this.canManage,
    required this.onBackToList,
    required this.onRetry,
    required this.onRetryProjects,
    required this.onEdit,
    required this.onArchive,
    required this.onAddProject,
    required this.onOpenProject,
    required this.onProjectsPageChanged,
    this.returnContext,
    this.onReturn,
    super.key,
  });

  final AsyncValue<Client> client;
  final AsyncValue<Paged<Project>> projects;
  final bool canManage;
  final VoidCallback onBackToList;
  final VoidCallback onRetry;
  final VoidCallback onRetryProjects;
  final ValueChanged<Client> onEdit;
  final ValueChanged<Client> onArchive;
  final ValueChanged<Client> onAddProject;
  final ValueChanged<Project> onOpenProject;
  final ValueChanged<int> onProjectsPageChanged;

  /// Where the user came from, when reached by a handoff.
  final ReturnContext? returnContext;
  final VoidCallback? onReturn;

  static const subtitle =
      'Relationship history, project ownership and clearly labeled credit '
      'context.';

  @override
  Widget build(BuildContext context) {
    return RecordDetailScaffold<Client>(
      record: client,
      onRetry: onRetry,
      onBack: onBackToList,
      backLabel: 'Back to clients',
      builder: (context, client, status) {
        final actions = ClientProfileActions.of(client, canManage: canManage);
        final standing = ClientStanding.of(client);
        final addProject = ModuleAction(
          label: 'Add project',
          icon: LucideIcons.plus,
          emphasis: ModuleActionEmphasis.primary,
          onPressed: actions.canAddProject ? () => onAddProject(client) : null,
          disabledReason: actions.addProjectBlockedReason,
        );
        return RecordDetailLayout(
          eyebrow: 'Client profile',
          title: client.name,
          subtitle: subtitle,
          icon: LucideIcons.users,
          isRefreshing: status.isRefreshing,
          refreshError: status.error == null
              ? null
              : asyncErrorMessage(status.error),
          returnContext: returnContext,
          onReturn: onReturn,
          actions: [
            if (context.screenSizeClass != ScreenSize.compact)
              ModuleAction(
                label: 'Clients',
                icon: LucideIcons.arrowLeft,
                onPressed: onBackToList,
              ),
            addProject,
          ],
          summary: ProfileSummaryCard(
            kicker: 'CLIENT PROFILE',
            title: client.name,
            subtitle: client.place ?? 'Place not provided',
            status: StatusBadge(label: standing.label, tone: standing.tone),
            actions: [
              ModuleAction(
                label: 'Edit client',
                icon: LucideIcons.pencil,
                onPressed: actions.canEdit ? () => onEdit(client) : null,
                disabledReason: actions.editBlockedReason,
              ),
              ModuleAction(
                label: 'Archive client',
                icon: LucideIcons.archive,
                onPressed: actions.canArchive ? () => onArchive(client) : null,
                disabledReason: actions.archiveBlockedReason,
              ),
            ],
          ),
          metrics: [
            MetricData(
              label: 'Owned projects',
              value: '${client.projectCount}',
              note: 'Projects remain client-owned',
              icon: LucideIcons.building2,
            ),
          ],
          notices: [
            if (client.isArchived)
              const Callout(
                message:
                    'This client is archived. Its history stays reviewable; '
                    'it cannot be edited or start projects.',
                tone: CalloutTone.warning,
              ),
          ],
          sections: [
            _ContactCard(client: client),
            OwnedProjectsCard(
              projects: projects,
              addProject: addProject,
              isArchived: client.isArchived,
              onOpenProject: onOpenProject,
              onPageChanged: onProjectsPageChanged,
              onRetry: onRetryProjects,
            ),
          ],
        );
      },
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard({required this.client});

  final Client client;

  @override
  Widget build(BuildContext context) {
    final notes = client.notes;
    return SurfaceCard(
      title: 'Contact & notes',
      subtitle: 'Client information and relationship context',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          DetailFieldList(
            layout: DetailFieldLayout.grid,
            fields: [
              DetailField(label: 'Phone', value: client.phone),
              DetailField(label: 'Email', value: client.email),
              DetailField(label: 'Place / site', value: client.place),
            ],
          ),
          DetailFieldList(
            fields: [
              DetailField(
                label: 'Relationship note',
                value: notes == null || notes.trim().isEmpty
                    ? 'No relationship note has been added.'
                    : notes,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
