import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee.dart';
import 'package:heavens_architecture/features/people/presentation/providers/save_employee_controller.dart';
import 'package:heavens_architecture/features/people/presentation/widgets/employee_form_fields.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';

/// Opens the add or edit employee form. Resolves to the saved employee, or
/// null when cancelled. The dialog closes only after the server confirms.
Future<Employee?> showEmployeeFormDialog(
  BuildContext context,
  WidgetRef ref, {
  Employee? existing,
}) {
  ref.read(saveEmployeeControllerProvider.notifier).reset();
  return showRecordFormDialog<Employee>(
    context: context,
    builder: (_) => EmployeeFormDialog(existing: existing),
  );
}

/// Binds [SaveEmployeeController] to a `RecordFormDialog`.
class EmployeeFormDialog extends ConsumerWidget {
  const EmployeeFormDialog({this.existing, super.key});

  /// The employee being edited, or null to add one.
  final Employee? existing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(saveEmployeeControllerProvider, (previous, next) {
      final saved = next.value;
      if ((previous?.isLoading ?? false) && !next.hasError && saved != null) {
        Navigator.of(context).pop(saved);
      }
    });
    final state = ref.watch(saveEmployeeControllerProvider);
    final error = state.error;
    final existing = this.existing;
    return RecordFormDialog(
      title: existing == null ? 'Add employee' : 'Edit ${existing.fullName}',
      subtitle: existing == null
          ? 'Pay settings feed attendance and payroll.'
          : 'Rate changes apply to future payroll only.',
      fields: EmployeeFormFields.all,
      initialValues: existing == null
          ? EmployeeFormFields.initialForNew()
          : EmployeeFormFields.initialFrom(existing),
      submitLabel: existing == null ? 'Save employee' : 'Save changes',
      keyGenerator: ref.read(idempotencyKeyGeneratorProvider),
      isSubmitting: state.isLoading,
      failure: error is Failure ? error : null,
      onSubmit: (submission) {
        final draft = EmployeeFormFields.toDraft(submission.values);
        final controller = ref.read(saveEmployeeControllerProvider.notifier);
        if (existing == null) {
          unawaited(controller.create(draft));
        } else {
          unawaited(controller.edit(existing.id, draft));
        }
      },
      onCancel: () => Navigator.of(context).pop(),
    );
  }
}
