import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/people/presentation/models/people_route_query.dart';
import 'package:heavens_architecture/features/people/presentation/pages/employee_detail_page.dart';
import 'package:heavens_architecture/features/people/presentation/pages/people_page.dart';

/// Routes owned by the people module. `app_router.dart` mounts them in their
/// destination's branch; this module edits only this file, taking every path
/// and name from `AppRoutes` (see `docs/features/foundation/f11-shell.md`).
List<RouteBase> peopleRoutes() => [
  GoRoute(
    path: AppRoutes.people,
    name: AppRoutes.peopleName,
    builder: (context, state) =>
        PeoplePage(query: PeopleRouteQuery.fromUri(state.uri)),
    routes: [
      GoRoute(
        path: AppRoutes.employeeDetailSegment,
        name: AppRoutes.employeeDetailName,
        builder: (context, state) => EmployeeDetailPage(
          employeeId: state.pathParameters[RouteParams.employeeId]!,
          location: state.uri,
        ),
      ),
    ],
  ),
];
