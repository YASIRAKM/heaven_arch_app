import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_route_query.dart';
import 'package:heavens_architecture/features/attendance/presentation/pages/attendance_detail_page.dart';
import 'package:heavens_architecture/features/attendance/presentation/pages/attendance_page.dart';

/// Routes owned by the attendance module. `app_router.dart` mounts them in their
/// destination's branch; this module edits only this file, taking every path
/// and name from `AppRoutes` (see `docs/features/foundation/f11-shell.md`).
List<RouteBase> attendanceRoutes() => [
  GoRoute(
    path: AppRoutes.attendance,
    name: AppRoutes.attendanceName,
    builder: (context, state) => AttendancePage(
      // A link without a date opens today's register.
      query: AttendanceRouteQuery.fromUri(state.uri, today: DateTime.now()),
      location: state.uri,
    ),
    routes: [
      GoRoute(
        path: AppRoutes.attendanceDetailSegment,
        name: AppRoutes.attendanceDetailName,
        builder: (context, state) => AttendanceDetailPage(
          attendanceId: state.pathParameters[RouteParams.attendanceId]!,
          location: state.uri,
        ),
      ),
    ],
  ),
];
