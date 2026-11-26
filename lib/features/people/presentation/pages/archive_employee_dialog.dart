import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee.dart';
import 'package:heavens_architecture/features/people/presentation/providers/archive_employee_controller.dart';
import 'package:heavens_architecture/shared/widgets/module/form/confirm_action_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';

/// Asks before `DELETE /employees/{id}`. Resolves to true once the server
/// confirmed the archive.
Future<bool> showArchiveEmployeeDialog(
  BuildContext context,
  WidgetRef ref,
  Employee employee,
) async {
  ref.read(archiveEmployeeControllerProvider.notifier).reset();
  final archived = await showRecordFormDialog<bool>(
    context: context,
    builder: (_) => ArchiveEmployeeDialog(employee: employee),
  );
  return archived ?? false;
}

class ArchiveEmployeeDialog extends ConsumerWidget {
  const ArchiveEmployeeDialog({required this.employee, super.key});

  final Employee employee;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(archiveEmployeeControllerProvider, (previous, next) {
      if ((previous?.isLoading ?? false) && (next.value ?? false)) {
        Navigator.of(context).pop(true);
      }
    });
    final state = ref.watch(archiveEmployeeControllerProvider);
    final error = state.error;
    return ConfirmActionDialog(
      title: 'Deactivate and archive ${employee.fullName}?',
      // The API hides an archived employee's attendance rows (soft-delete
      // filter on the required Employee join) and has no restore endpoint.
      message:
          'The employee leaves the directory and cannot be picked for new '
          'attendance. Their attendance records will no longer appear in the '
          'Attendance register, and an archived employee cannot be restored. '
          'To keep their history visible, set the employee to Inactive '
          'instead.',
      summary: [
        employee.fullName,
        employee.role,
      ].whereType<String>().join(' · '),
      confirmLabel: 'Deactivate & archive',
      keyGenerator: ref.read(idempotencyKeyGeneratorProvider),
      isSubmitting: state.isLoading,
      failure: error is Failure ? error : null,
      // DELETE /employees is not idempotent, so the key is not sent.
      onConfirm: (_) => unawaited(
        ref
            .read(archiveEmployeeControllerProvider.notifier)
            .archive(employee.id),
      ),
      onCancel: () => Navigator.of(context).pop(false),
    );
  }
}
