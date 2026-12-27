import 'package:heavens_architecture/app/router/app_navigation.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/user_role.dart';

/// The router's redirect for the shell, kept pure so it can be tested
/// without a widget tree. Returns `null` to stay on [path].
///
/// * The prototype's aliases: `/` to the project workspace, `/operations` to
///   People, `/money` to Bills.
/// * A deep link to a module [role] cannot see goes to the first module of
///   the same destination that it can. This is a usability aid; the API
///   still enforces access.
String? shellRedirect(String path, UserRole? role) {
  final alias = switch (path) {
    AppRoutes.root => AppRoutes.home,
    AppRoutes.projectsWorkspace => AppRoutes.projects,
    AppRoutes.operations => AppRoutes.people,
    AppRoutes.money => AppRoutes.bills,
    _ => null,
  };
  if (alias != null) return alias;
  if (path.startsWith('${AppRoutes.projectsWorkspace}/')) {
    return AppRoutes.projects;
  }

  final module = AppModule.forPath(path);
  if (module == null || module.isVisibleTo(role)) return null;
  return AppNavigation.defaultLocation(module.destination, role);
}
