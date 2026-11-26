import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_route_query.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// Locations the attendance pages navigate to. Paths and query keys come
/// from `routes.dart`.
abstract final class AttendanceNavigation {
  /// `/operations/attendance/:attendanceId`.
  static String detailPath(String attendanceId) => AppRoutes.attendanceDetail
      .replaceFirst(':${RouteParams.attendanceId}', attendanceId);

  /// The payroll week containing [dayInWeek] (UX journey C: the selected
  /// period hands off to Money Payroll). Payroll reads `?week=yyyy-MM-dd`,
  /// any date inside the week.
  static String payroll(DateTime dayInWeek, {required ReturnContext back}) =>
      handoffLocation(
        AppRoutes.payroll,
        query: {PayrollQueryKeys.week: DateOnly.format(dayInWeek)},
        returnTo: back,
      );

  /// Opens a record with the way back to [back].
  static String record(String attendanceId, {required ReturnContext back}) =>
      handoffLocation(detailPath(attendanceId), returnTo: back);

  /// Shows [next], keeping the way back a handoff brought along.
  static void show(
    BuildContext context,
    AttendanceRouteQuery next, {
    ReturnContext? keep,
  }) => context.goNamed(
    AppRoutes.attendanceName,
    queryParameters: {
      ...next.toQueryParameters(),
      ...?keep?.toQueryParameters(),
    },
  );

  /// The way back to the current attendance screen.
  static ReturnContext here(Uri location) =>
      ReturnContext(path: location.toString(), label: 'Attendance');
}
