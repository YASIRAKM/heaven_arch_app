import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/project_mutations.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/project_permissions.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/projects_queries.dart';
import 'package:heavens_architecture/features/projects/presentation/widgets/projects_list_view.dart';
import 'package:heavens_architecture/shared/projects/project_form.dart';
import 'package:heavens_architecture/shared/state/async_write_state.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';

/// `/projects` and the `/projects/workspace` picker. Filters, search and
/// page live in the URL so a refresh or shared link shows the same list.
class ProjectsListPage extends ConsumerStatefulWidget {
  const ProjectsListPage({
    required this.uri,
    this.pickerMode = false,
    this.pickerTab,
    super.key,
  });

  final Uri uri;

  /// True on `/projects/workspace`: rows open the workspace at [pickerTab].
  final bool pickerMode;
  final String? pickerTab;

  /// The list query a URL describes.
  static ProjectListQuery queryFromUri(Uri uri) {
    final q = uri.queryParameters;
    final page = int.tryParse(q[ProjectsQuery.page] ?? '') ?? 1;
    return ProjectListQuery(
      page: page < 1 ? 1 : page,
      search: (q[ProjectsQuery.search]?.trim().isEmpty ?? true)
          ? null
          : q[ProjectsQuery.search]!.trim(),
      status: ProjectStatus.values.asNameMap()[q[ProjectsQuery.status]],
      clientId: q[ProjectsQuery.clientId],
    );
  }

  @override
  ConsumerState<ProjectsListPage> createState() => _ProjectsListPageState();
}

class _ProjectsListPageState extends ConsumerState<ProjectsListPage> {
  static const _debounce = Duration(milliseconds: 350);
  Timer? _searchTimer;

  @override
  void dispose() {
    _searchTimer?.cancel();
    super.dispose();
  }

  ProjectListQuery get _query => ProjectsListPage.queryFromUri(widget.uri);

  void _go(ProjectListQuery query) {
    final search = switch (query.search) {
      final s? when s.isNotEmpty => s,
      _ => null,
    };
    final params = <String, String>{
      ProjectsQuery.search: ?search,
      ProjectsQuery.status: ?query.status?.name,
      ProjectsQuery.clientId: ?query.clientId,
      if (query.page > 1) ProjectsQuery.page: '${query.page}',
    };
    context.goNamed(
      widget.pickerMode
          ? AppRoutes.projectsWorkspaceName
          : AppRoutes.projectsName,
      queryParameters: params,
    );
  }

  void _onSearchChanged(String text) {
    _searchTimer?.cancel();
    _searchTimer = Timer(_debounce, () {
      if (!mounted) return;
      final trimmed = text.trim();
      _go(_query.copyWith(search: trimmed.isEmpty ? null : trimmed, page: 1));
    });
  }

  void _open(Project project) {
    final tab = widget.pickerTab;
    if (tab != null) {
      context.goNamed(
        AppRoutes.projectWorkspaceTabName,
        pathParameters: {
          RouteParams.projectId: project.id,
          RouteParams.tab: tab,
        },
      );
    } else {
      context.goNamed(
        AppRoutes.projectWorkspaceName,
        pathParameters: {RouteParams.projectId: project.id},
      );
    }
  }

  Future<void> _add(List<ClientOption> clients) async {
    ref.read(projectFormControllerProvider.notifier).reset();
    final keyGenerator = ref.read(idempotencyKeyGeneratorProvider);
    final fields = ProjectFormFields.forCreate(clients);
    final created = await showRecordFormDialog<Project>(
      context: context,
      builder: (dialogContext) => Consumer(
        builder: (context, ref, _) {
          ref.listen(projectFormControllerProvider, (previous, next) {
            final project = confirmedValue(previous, next);
            if (project != null) Navigator.of(dialogContext).pop(project);
          });
          final state = ref.watch(projectFormControllerProvider);
          return RecordFormDialog(
            title: 'Add project',
            subtitle: 'The project belongs to one active client.',
            fields: fields,
            initialValues: ProjectFormFields.initialForCreate(
              clientId: _query.clientId,
            ),
            submitLabel: 'Save project',
            keyGenerator: keyGenerator,
            isSubmitting: state.isLoading,
            failure: failureOf(state),
            onSubmit: (submission) {
              final clientId = ProjectFormFields.clientIdOf(submission.values);
              if (clientId == null) return;
              unawaited(
                ref
                    .read(projectFormControllerProvider.notifier)
                    .create(
                      clientId: clientId,
                      draft: ProjectFormFields.draftOf(submission.values),
                    ),
              );
            },
            onCancel: () => Navigator.of(dialogContext).pop(),
          );
        },
      ),
    );
    if (created == null || !mounted) return;
    context.showSnackBar('Project ${created.name} created.');
    _open(created);
  }

  @override
  Widget build(BuildContext context) {
    final query = _query;
    final permissions = ProjectPermissions(ref.watch(currentUserRoleProvider));
    final records = ref.watch(projectsListProvider(query));
    final counts = widget.pickerMode
        ? null
        : ref.watch(projectStatusCountsProvider).value;
    final clients = permissions.canManage && !widget.pickerMode
        ? ref.watch(clientOptionsProvider)
        : null;
    final clientList = clients?.value;
    final clientFilterName = query.clientId == null
        ? null
        : records.value?.items.firstOrNull?.clientName ?? 'this client';
    return ProjectsListView(
      pickerMode: widget.pickerMode,
      records: records,
      counts: counts == null
          ? null
          : ProjectCountsViewData(
              active: counts.active,
              planned: counts.planned,
              onHold: counts.onHold,
            ),
      search: query.search ?? '',
      status: query.status,
      onSearchChanged: _onSearchChanged,
      onStatusChanged: (status) => _go(query.copyWith(status: status, page: 1)),
      onPageChanged: (page) => _go(query.copyWith(page: page)),
      onOpen: _open,
      onRetry: () => ref.invalidate(projectsListProvider(query)),
      onClearFilters: () => _go(const ProjectListQuery()),
      onAdd: clientList == null ? null : () => unawaited(_add(clientList)),
      addDisabledReason: !permissions.canManage
          ? 'Only an owner or administrator can add projects.'
          : (clients?.hasError ?? false)
          ? 'Clients could not be loaded. Refresh to try again.'
          : 'Loading clients…',
      clientFilterName: clientFilterName,
      onClearClientFilter: query.clientId == null
          ? null
          : () => _go(query.copyWith(clientId: null, page: 1)),
    );
  }
}
