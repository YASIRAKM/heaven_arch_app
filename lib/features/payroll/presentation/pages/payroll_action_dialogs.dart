import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_action_result.dart';
import 'package:heavens_architecture/shared/widgets/module/form/confirm_action_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';

/// The write state both payroll action controllers expose.
typedef PayrollActionState = AsyncValue<PayrollActionResult?>;

Failure? _failureOf(PayrollActionState state) => switch (state.error) {
  final Failure failure => failure,
  _ => null,
};

/// Closes the dialog with the confirmed result once the server answers. The
/// dialog stays open, with the user's input, on failure.
void _closeOnSuccess(
  WidgetRef ref,
  BuildContext dialogContext,
  ProviderListenable<PayrollActionState> provider,
) {
  ref.listen(provider, (previous, next) {
    if (previous?.isLoading != true) return;
    if (next case AsyncData(value: final result?)) {
      Navigator.of(dialogContext).pop(result);
    }
  });
}

/// A `RecordFormDialog` bound to a payroll action controller: busy state,
/// server failures (field errors land on the matching input) and closing on
/// success.
class PayrollActionFormDialog extends ConsumerWidget {
  const PayrollActionFormDialog({
    required this.provider,
    required this.title,
    required this.fields,
    required this.submitLabel,
    required this.onSubmit,
    this.subtitle,
    this.note,
    this.initialValues = const RecordFormValues.empty(),
    super.key,
  });

  final ProviderListenable<PayrollActionState> provider;
  final String title;
  final String? subtitle;
  final String? note;
  final List<RecordFieldSpec<Object?>> Function(WidgetRef ref) fields;
  final RecordFormValues initialValues;
  final String submitLabel;
  final void Function(WidgetRef ref, RecordFormSubmission submission) onSubmit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    _closeOnSuccess(ref, context, provider);
    final state = ref.watch(provider);
    return RecordFormDialog(
      title: title,
      subtitle: subtitle,
      note: note,
      fields: fields(ref),
      initialValues: initialValues,
      submitLabel: submitLabel,
      keyGenerator: ref.watch(idempotencyKeyGeneratorProvider),
      isSubmitting: state.isLoading,
      failure: _failureOf(state),
      onSubmit: (submission) => onSubmit(ref, submission),
      onCancel: () => Navigator.of(context).pop(),
    );
  }
}

/// A `ConfirmActionDialog` bound to a payroll action controller. The key it
/// hands over is created when the dialog opens and reused on retry.
class PayrollActionConfirmDialog extends ConsumerWidget {
  const PayrollActionConfirmDialog({
    required this.provider,
    required this.title,
    required this.message,
    required this.confirmLabel,
    required this.onConfirm,
    this.summary,
    super.key,
  });

  final ProviderListenable<PayrollActionState> provider;
  final String title;
  final String message;
  final String? summary;
  final String confirmLabel;
  final void Function(WidgetRef ref, IdempotencyKey key) onConfirm;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    _closeOnSuccess(ref, context, provider);
    final state = ref.watch(provider);
    return ConfirmActionDialog(
      title: title,
      message: message,
      summary: summary,
      confirmLabel: confirmLabel,
      keyGenerator: ref.watch(idempotencyKeyGeneratorProvider),
      isSubmitting: state.isLoading,
      failure: _failureOf(state),
      onConfirm: (key) => onConfirm(ref, key),
      onCancel: () => Navigator.of(context).pop(),
    );
  }
}
