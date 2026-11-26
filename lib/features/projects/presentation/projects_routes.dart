import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/projects/presentation/pages/project_workspace_page.dart';
import 'package:heavens_architecture/features/projects/presentation/pages/projects_list_page.dart';

/// Routes owned by the projects module. `app_router.dart` mounts them in their
/// destination's branch; this module edits only this file, taking every path
/// and name from `AppRoutes` (see `docs/features/foundation/f11-shell.md`).
///
/// `workspace` is declared before `:projectId/workspace` so the literal path
/// is not read as a project id, as in the React route table. The bare
/// `/projects/workspace` (the app's home) asks which project to open instead
/// of picking one, because project context comes from the route.
List<RouteBase> projectsRoutes() => [
  GoRoute(
    path: AppRoutes.projects,
    name: AppRoutes.projectsName,
    builder: (context, state) => ProjectsListPage(uri: state.uri),
    routes: [
      GoRoute(
        path: AppRoutes.projectsWorkspaceSegment,
        name: AppRoutes.projectsWorkspaceName,
        builder: _picker,
        routes: [
          GoRoute(
            path: AppRoutes.workspaceTabSegment,
            name: AppRoutes.projectsWorkspaceTabName,
            builder: _picker,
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

Widget _picker(BuildContext context, GoRouterState state) => ProjectsListPage(
  key: const ValueKey('project-picker'),
  uri: state.uri,
  pickerMode: true,
  pickerTab: state.pathParameters[RouteParams.tab],
);

Widget _workspace(BuildContext context, GoRouterState state) {
  final projectId = state.pathParameters[RouteParams.projectId] ?? '';
  return ProjectWorkspacePage(
    key: ValueKey('workspace-$projectId'),
    projectId: projectId,
    tab: state.pathParameters[RouteParams.tab],
    uri: state.uri,
  );
}
