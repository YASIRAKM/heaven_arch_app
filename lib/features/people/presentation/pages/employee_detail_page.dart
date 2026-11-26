import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee.dart';
import 'package:heavens_architecture/features/people/presentation/models/people_permissions.dart';
import 'package:heavens_architecture/features/people/presentation/pages/archive_employee_dialog.dart';
import 'package:heavens_architecture/features/people/presentation/pages/employee_form_dialog.dart';
import 'package:heavens_architecture/features/people/presentation/providers/employee_detail_controller.dart';
import 'package:heavens_architecture/features/people/presentation/widgets/employee_detail_view.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// `/operations/people/:employeeId`: re-fetches the employee from the id in
/// the path. [location] is the current URI, used for the way back.
class EmployeeDetailPage extends ConsumerWidget {
  const EmployeeDetailPage({
    required this.employeeId,
    required this.location,
    super.key,
  });

  final String employeeId;
  final Uri location;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final employee = ref.watch(employeeDetailControllerProvider(employeeId));
    final role = ref.watch(currentUserRoleProvider);
    final canManage = PeoplePermissions.canManage(role);
    final loaded = employee.value;
    final returnContext = ReturnContext.fromUri(location);
    final here = ReturnContext(
      path: location.toString(),
      label: loaded?.fullName ?? 'Employee',
    );

    return EmployeeDetailView(
      employee: employee,
      onRetry: () =>
          ref.invalidate(employeeDetailControllerProvider(employeeId)),
      onBack: () => context.goNamed(AppRoutes.peopleName),
      returnContext: returnContext,
      onReturn: returnContext == null
          ? null
          : () => context.go(returnContext.path),
      onEdit: canManage && loaded != null
          ? () => unawaited(_edit(context, ref, loaded))
          : null,
      onArchive: canManage && loaded != null && loaded.isActive
          ? () => unawaited(_archive(context, ref, loaded))
          : null,
      onOpenAttendance: PeoplePermissions.canOpenAttendance(role)
          ? () => context.go(
              handoffLocation(
                AppRoutes.attendance,
                // The attendance register reads this filter from its URL.
                query: {RouteParams.employeeId: employeeId},
                returnTo: here,
              ),
            )
          : null,
      onOpenPayroll: PeoplePermissions.canOpenPayroll(role)
          ? () => context.go(handoffLocation(AppRoutes.payroll, returnTo: here))
          : null,
    );
  }

  Future<void> _edit(
    BuildContext context,
    WidgetRef ref,
    Employee employee,
  ) async {
    final saved = await showEmployeeFormDialog(
      context,
      ref,
      existing: employee,
    );
    if (saved != null && context.mounted) {
      context.showSnackBar('Changes to ${saved.fullName} saved.');
    }
  }

  Future<void> _archive(
    BuildContext context,
    WidgetRef ref,
    Employee employee,
  ) async {
    final archived = await showArchiveEmployeeDialog(context, ref, employee);
    if (archived && context.mounted) {
      context
        ..showSnackBar('${employee.fullName} was deactivated and archived.')
        ..goNamed(AppRoutes.peopleName);
    }
  }
}
