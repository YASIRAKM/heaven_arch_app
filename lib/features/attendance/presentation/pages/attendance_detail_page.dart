import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_permissions.dart';
import 'package:heavens_architecture/features/attendance/presentation/pages/attendance_form_dialog.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_detail_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_save_outcome.dart';
import 'package:heavens_architecture/features/attendance/presentation/widgets/attendance_detail_view.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// `/operations/attendance/:attendanceId`: re-fetches the row from the id in
/// the path. [location] is the current URI, used for the way back.
class AttendanceDetailPage extends ConsumerWidget {
  const AttendanceDetailPage({
    required this.attendanceId,
    required this.location,
    super.key,
  });

  final String attendanceId;
  final Uri location;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final record = ref.watch(attendanceDetailControllerProvider(attendanceId));
    final role = ref.watch(currentUserRoleProvider);
    final loaded = record.value;
    final returnContext = ReturnContext.fromUri(location);

    return AttendanceDetailView(
      record: record,
      onRetry: () =>
          ref.invalidate(attendanceDetailControllerProvider(attendanceId)),
      onBack: () => context.goNamed(AppRoutes.attendanceName),
      returnContext: returnContext,
      onReturn: returnContext == null
          ? null
          : () => context.go(returnContext.path),
      onEdit: AttendancePermissions.canRecord(role) && loaded != null
          ? () => unawaited(_edit(context, ref, loaded))
          : null,
      onOpenEmployee:
          AttendancePermissions.canOpenEmployee(role) && loaded != null
          ? () => context.go(
              handoffLocation(
                AppRoutes.employeeDetail.replaceFirst(
                  ':${RouteParams.employeeId}',
                  loaded.employeeId,
                ),
                returnTo: ReturnContext(
                  path: location.toString(),
                  label: 'Attendance record',
                ),
              ),
            )
          : null,
    );
  }

  Future<void> _edit(
    BuildContext context,
    WidgetRef ref,
    AttendanceRecord record,
  ) async {
    final outcome = await showAttendanceFormDialog(
      context,
      ref,
      existing: record,
    );
    if (outcome is AttendanceSaved && context.mounted) {
      context.showSnackBar('Attendance changes saved.');
    }
  }
}
