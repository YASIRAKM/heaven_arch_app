import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client_removal.dart';
import 'package:heavens_architecture/features/clients/presentation/pages/client_form_dialog.dart';
import 'package:heavens_architecture/features/clients/presentation/pages/client_project_form_dialog.dart';
import 'package:heavens_architecture/features/clients/presentation/pages/remove_client_dialog.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/client_permissions.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/client_profile_controller.dart';
import 'package:heavens_architecture/features/clients/presentation/widgets/client_profile_view.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// `/clients/:clientId`: binds the profile and its owned projects. The id
/// comes from the path, so a deep link or refresh re-fetches it.
class ClientProfilePage extends ConsumerWidget {
  const ClientProfilePage({
    required this.clientId,
    this.returnContext,
    super.key,
  });

  final String clientId;

  /// From `returnTo`/`returnLabel` when another module handed off here.
  final ReturnContext? returnContext;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final back = returnContext;
    final flows = _ProfileFlows(context: context, clientId: clientId);
    return ClientProfileView(
      client: ref.watch(clientProfileControllerProvider(clientId)),
      projects: ref.watch(clientProjectsControllerProvider(clientId)),
      canManage: ref.watch(canManageClientsForSessionProvider),
      returnContext: back,
      onReturn: back == null ? null : () => context.go(back.path),
      onBackToList: flows.backToList,
      onRetry: () => ref.invalidate(clientProfileControllerProvider(clientId)),
      onRetryProjects: () =>
          ref.invalidate(clientProjectsControllerProvider(clientId)),
      onEdit: (client) => unawaited(flows.edit(client)),
      onArchive: (client) => unawaited(flows.archive(client)),
      onAddProject: (client) => unawaited(flows.addProject(client)),
      onOpenProject: flows.openProject,
      onProjectsPageChanged: (page) =>
          ref.read(clientProjectsPageProvider(clientId).notifier).set(page),
    );
  }
}

/// The profile's navigation and dialog flows. Each dialog closes only after
/// the server confirms; the feedback follows from its result.
final class _ProfileFlows {
  const _ProfileFlows({required this.context, required this.clientId});

  final BuildContext context;
  final String clientId;

  void backToList() => context.goNamed(AppRoutes.clientsName);

  Future<void> edit(Client client) async {
    final saved = await showClientFormDialog(context, client: client);
    if (saved == null || !context.mounted) return;
    context.showSnackBar('${saved.name} saved');
  }

  Future<void> archive(Client client) async {
    final removal = await showRemoveClientDialog(context, client: client);
    if (removal == null || !context.mounted) return;
    switch (removal) {
      case ClientRemoval.archived:
        context.showSnackBar('${client.name} archived');
      case ClientRemoval.deleted:
        context.showSnackBar(
          '${client.name} deleted: it had no project history',
        );
        backToList();
    }
  }

  Future<void> addProject(Client client) async {
    final created = await showClientProjectFormDialog(context, client: client);
    if (created == null || !context.mounted) return;
    context.showSnackBar('Project ${created.name} created');
  }

  /// Opens the project workspace with a way back to this profile.
  void openProject(Project project) => context.go(
    handoffLocation(
      AppRoutes.projectWorkspace.replaceFirst(
        ':${RouteParams.projectId}',
        Uri.encodeComponent(project.id),
      ),
      returnTo: ReturnContext(
        path: AppRoutes.clientProfile.replaceFirst(
          ':${RouteParams.clientId}',
          Uri.encodeComponent(clientId),
        ),
        label: project.clientName,
      ),
    ),
  );
}
