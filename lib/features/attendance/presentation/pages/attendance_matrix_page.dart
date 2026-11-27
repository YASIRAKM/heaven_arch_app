import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_matrix.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_permissions.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_route_query.dart';
import 'package:heavens_architecture/features/attendance/presentation/pages/attendance_navigation.dart';
import 'package:heavens_architecture/features/attendance/presentation/pages/attendance_record_flow.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_form_options_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_matrix_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_period_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/widgets/attendance_matrix_view.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// `/operations/attendance?view=matrix`: binds [AttendanceMatrixView] to
/// the matrix of the business week containing the URL's date.
class AttendanceMatrixPage extends ConsumerWidget {
  const AttendanceMatrixPage({
    required this.query,
    required this.location,
    super.key,
  });

  final AttendanceRouteQuery query;
  final Uri location;

  static const _week = Duration(days: 7);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scope = query.scope;
    final matrix = ref.watch(attendanceMatrixControllerProvider(scope));
    final period = ref
        .watch(
          attendancePeriodControllerProvider(AttendanceView.matrix, query.date),
        )
        .value;
    final role = ref.watch(currentUserRoleProvider);
    final returnContext = ReturnContext.fromUri(location);
    final here = AttendanceNavigation.here(location);
    final scopeLabel = _resolveScopeLabel(ref, query, role, matrix.value?.rows);

    void show(AttendanceRouteQuery next) =>
        AttendanceNavigation.show(context, next, keep: returnContext);

    return AttendanceMatrixView(
      matrix: matrix,
      period: period,
      query: query,
      scopeLabel: scopeLabel,
      onViewChanged: (view) => show(query.withView(view)),
      onPreviousWeek: () => show(query.withDate(query.date.subtract(_week))),
      onNextWeek: () => show(query.withDate(query.date.add(_week))),
      onPickDate: () => unawaited(_pickDate(context, show)),
      onOpenRecord: (record) =>
          context.go(AttendanceNavigation.record(record.id, back: here)),
      onClearScope: () => show(query.cleared),
      onRetry: () {
        ref
          ..invalidate(weekStartControllerProvider)
          ..invalidate(attendanceMatrixControllerProvider(scope));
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
          ? () => context.go(
              AttendanceNavigation.payroll(
                period?.from ?? query.date,
                back: here,
              ),
            )
          : null,
      returnContext: returnContext,
      onReturn: returnContext == null
          ? null
          : () => context.go(returnContext.path),
    );
  }

  static String? _resolveScopeLabel(
    WidgetRef ref,
    AttendanceRouteQuery query,
    UserRole? role,
    List<AttendanceMatrixRow>? rows,
  ) {
    final employeeId = query.employeeId;
    if (employeeId != null) {
      if (rows != null) {
        for (final row in rows) {
          if (row.employeeId == employeeId) return row.employeeName;
        }
      }
      if (AttendancePermissions.canRecord(role)) {
        return ref
            .watch(attendanceEmployeeOptionsControllerProvider)
            .value
            ?.where((e) => e.id == employeeId)
            .firstOrNull
            ?.fullName;
      }
      return null;
    }
    final projectId = query.projectId;
    if (projectId != null && AttendancePermissions.canRecord(role)) {
      return ref
          .watch(attendanceProjectOptionsControllerProvider)
          .value
          ?.where((p) => p.id == projectId)
          .firstOrNull
          ?.name;
    }
    return null;
  }

  Future<void> _pickDate(
    BuildContext context,
    void Function(AttendanceRouteQuery) show,
  ) async {
    final picked = await pickAttendanceDate(context, query.date);
    if (picked != null && context.mounted) show(query.withDate(picked));
  }
}
