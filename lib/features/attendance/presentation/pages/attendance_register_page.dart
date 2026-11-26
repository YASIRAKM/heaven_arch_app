import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_period.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_permissions.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_route_query.dart';
import 'package:heavens_architecture/features/attendance/presentation/pages/attendance_navigation.dart';
import 'package:heavens_architecture/features/attendance/presentation/pages/attendance_record_flow.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_counts_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_period_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_register_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/widgets/attendance_register_view.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// The daily and weekly register: binds [AttendanceRegisterView] to its
/// controllers. The view state ([query]) comes from the URL and every change
/// goes back into it, keeping any way back a handoff brought along.
class AttendanceRegisterPage extends ConsumerWidget {
  const AttendanceRegisterPage({
    required this.query,
    required this.location,
    super.key,
  });

  final AttendanceRouteQuery query;

  /// The current URI, for the way back from records opened here.
  final Uri location;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final records = ref.watch(attendanceRegisterControllerProvider(query));
    final counts = ref.watch(attendanceCountsControllerProvider(query.scope));
    final period = ref
        .watch(attendancePeriodControllerProvider(query.view, query.date))
        .value;
    final role = ref.watch(currentUserRoleProvider);
    final returnContext = ReturnContext.fromUri(location);
    final here = AttendanceNavigation.here(location);

    void show(AttendanceRouteQuery next) =>
        AttendanceNavigation.show(context, next, keep: returnContext);

    return AttendanceRegisterView(
      records: records,
      counts: counts,
      period: period,
      query: query,
      onViewChanged: (view) => show(query.withView(view)),
      onStatusChanged: (status) => show(query.withStatus(status)),
      onClearFilters: () => show(query.cleared),
      onPageChanged: (page) => show(query.withPage(page)),
      onPickDate: () => unawaited(_pickDate(context, show)),
      onOpen: (record) =>
          context.go(AttendanceNavigation.record(record.id, back: here)),
      onRetry: () {
        ref
          ..invalidate(weekStartControllerProvider)
          ..invalidate(attendanceRegisterControllerProvider(query))
          ..invalidate(attendanceCountsControllerProvider(query.scope));
      },
      onRecord: AttendancePermissions.canRecord(role)
          ? () => unawaited(
              recordAttendanceFlow(
                context,
                ref,
                date: query.date,
                employeeId: query.employeeId,
                back: here,
              ),
            )
          : null,
      onReviewPayroll: AttendancePermissions.canOpenPayroll(role)
          ? () => _reviewPayroll(context, period, here)
          : null,
      returnContext: returnContext,
      onReturn: returnContext == null
          ? null
          : () => context.go(returnContext.path),
    );
  }

  Future<void> _pickDate(
    BuildContext context,
    void Function(AttendanceRouteQuery) show,
  ) async {
    final picked = await pickAttendanceDate(context, query.date);
    if (picked != null && context.mounted) show(query.withDate(picked));
  }

  // Payroll is reviewed for the week the register shows (UX journey C). A
  // day view hands over its day, which lies inside the week.
  void _reviewPayroll(
    BuildContext context,
    AttendancePeriod? period,
    ReturnContext here,
  ) => context.go(
    AttendanceNavigation.payroll(period?.from ?? query.date, back: here),
  );
}
