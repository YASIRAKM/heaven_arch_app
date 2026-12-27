import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/projects/presentation/pages/project_workspace_page.dart';
import 'package:heavens_architecture/features/projects/presentation/pages/projects_list_page.dart';

/// Routes owned by the projects module.
///
/// Legacy `/projects/workspace[/:tab]` links (without a project id) redirect to
/// the unified `/projects` directory where every row opens its workspace at
/// `/projects/:projectId/workspace[/:tab]`.
List<RouteBase> projectsRoutes() => [
  GoRoute(
    path: AppRoutes.projects,
    name: AppRoutes.projectsName,
    builder: (context, state) => ProjectsListPage(uri: state.uri),
    routes: [
      GoRoute(
        path: AppRoutes.projectsWorkspaceSegment,
        name: AppRoutes.projectsWorkspaceName,
        redirect: (_, state) => _projectsAlias(state.uri),
        routes: [
          GoRoute(
            path: AppRoutes.workspaceTabSegment,
            name: AppRoutes.projectsWorkspaceTabName,
            redirect: (_, state) => _projectsAlias(state.uri),
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.projectWorkspaceSegment,
        name: AppRoutes.projectWorkspaceName,
        builder: _workspace,
        routes: [
          GoRoute(
            path: AppRoutes.workspaceTabSegment,
            name: AppRoutes.projectWorkspaceTabName,
            builder: _workspace,
          ),
        ],
      ),
    ],
  ),
];

String _projectsAlias(Uri uri) => Uri(
  path: AppRoutes.projects,
  queryParameters: uri.queryParameters.isEmpty ? null : uri.queryParameters,
).toString();

Widget _workspace(BuildContext context, GoRouterState state) {
  final projectId = state.pathParameters[RouteParams.projectId] ?? '';
  return ProjectWorkspacePage(
    key: ValueKey('workspace-$projectId'),
    projectId: projectId,
    tab: state.pathParameters[RouteParams.tab],
    uri: state.uri,
  );
}
