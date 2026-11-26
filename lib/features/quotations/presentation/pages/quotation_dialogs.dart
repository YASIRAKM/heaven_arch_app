import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/quotations/domain/calculations/quotation_preview_calculator.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_template.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_draft_mapper.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_revisions.dart';
import 'package:heavens_architecture/features/quotations/presentation/providers/quotation_mutation_controller.dart';
import 'package:heavens_architecture/features/quotations/presentation/providers/quotation_mutation_state.dart';
import 'package:heavens_architecture/features/quotations/presentation/providers/quotation_queries.dart';
import 'package:heavens_architecture/features/quotations/presentation/widgets/quotation_builder_dialog.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/module/form/confirm_action_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';

/// Opens each quotation write as a dialog bound to
/// [QuotationMutationController]. Each returns the quotation the server
/// saved, or null when the user cancelled. The dialog stays open with the
/// user's input and the server's message when a write fails.

const _approveNotes = TextAreaFieldSpec(
  key: 'notes',
  label: 'Approval notes',
  placeholder: 'Optional, for example "Approved by client on call"',
  maxLength: 1000,
);

const _rejectReason = TextAreaFieldSpec(
  key: 'reason',
  label: 'Reason',
  required: true,
  placeholder: 'What needs to change before this can be approved',
  maxLength: 500,
);

/// Create (when [editing] is null) or edit a Draft.
Future<Quotation?> showQuotationBuilder(
  BuildContext context,
  WidgetRef ref, {
  required String projectId,
  required String projectName,
  Quotation? editing,
}) {
  final mutation = editing == null
      ? QuotationMutation.create
      : QuotationMutation.update;
  return _show(
    context,
    ref,
    mutation,
    (context, ref, state) {
      final controller = ref.read(quotationMutationControllerProvider.notifier);
      final templates = editing == null
          ? ref.watch(quotationTemplatesProvider).value ?? const []
          : const <QuotationTemplate>[];
      return QuotationBuilderDialog(
        title: editing == null ? 'Create quotation' : 'Edit draft quotation',
        submitLabel: editing == null ? 'Save draft' : 'Save changes',
        projectName: projectName,
        today: DateTime.now(),
        initial: editing?.toDraft(),
        templates: templates,
        preview: QuotationPreviewCalculator.calculate,
        isSubmitting: state.running == mutation,
        failure: state.failureOf(mutation),
        onCancel: () => Navigator.of(context).pop(),
        onSubmit: (draft) => unawaited(
          editing == null
              ? controller.create(projectId: projectId, draft: draft)
              : controller.update(
                  projectId: projectId,
                  quotationId: editing.id,
                  draft: draft,
                ),
        ),
      );
    },
  );
}

Future<Quotation?> showSubmitQuotationDialog(
  BuildContext context,
  WidgetRef ref,
  Quotation quotation,
) => _show(
  context,
  ref,
  QuotationMutation.submit,
  (context, ref, state) => ConfirmActionDialog(
    title: 'Submit for review',
    message:
        'The draft is locked for editing and goes to an Owner or '
        'Administrator for approval. It has no ledger effect yet.',
    summary: _summary(quotation),
    confirmLabel: 'Submit',
    keyGenerator: ref.read(idempotencyKeyGeneratorProvider),
    isSubmitting: state.running == QuotationMutation.submit,
    failure: state.failureOf(QuotationMutation.submit),
    onCancel: () => Navigator.of(context).pop(),
    // Submit is not an idempotent endpoint; the key is not sent.
    onConfirm: (_) => unawaited(
      ref
          .read(quotationMutationControllerProvider.notifier)
          .submit(projectId: quotation.projectId, quotationId: quotation.id),
    ),
  ),
);

Future<Quotation?> showApproveQuotationDialog(
  BuildContext context,
  WidgetRef ref,
  Quotation quotation,
) => _show(
  context,
  ref,
  QuotationMutation.approve,
  (context, ref, state) => RecordFormDialog(
    title: 'Approve quotation',
    subtitle: _summary(quotation),
    note:
        'Approval adds ${formatMoney(quotation.grandTotal)} as approved '
        'project credit. It does not record a cash receipt. An earlier '
        'approved revision of this quotation is superseded.',
    fields: const [_approveNotes],
    submitLabel: 'Approve',
    keyGenerator: ref.read(idempotencyKeyGeneratorProvider),
    isSubmitting: state.running == QuotationMutation.approve,
    failure: state.failureOf(QuotationMutation.approve),
    onCancel: () => Navigator.of(context).pop(),
    onSubmit: (submission) => unawaited(
      ref
          .read(quotationMutationControllerProvider.notifier)
          .approve(
            projectId: quotation.projectId,
            quotationId: quotation.id,
            idempotencyKey: submission.idempotencyKey,
            notes: submission.values.get(_approveNotes),
          ),
    ),
  ),
);

Future<Quotation?> showRejectQuotationDialog(
  BuildContext context,
  WidgetRef ref,
  Quotation quotation,
) => _show(
  context,
  ref,
  QuotationMutation.reject,
  (context, ref, state) => RecordFormDialog(
    title: 'Reject quotation',
    subtitle: _summary(quotation),
    note: 'A rejected quotation has no ledger effect. It can be revised.',
    fields: const [_rejectReason],
    submitLabel: 'Reject',
    keyGenerator: ref.read(idempotencyKeyGeneratorProvider),
    isSubmitting: state.running == QuotationMutation.reject,
    failure: state.failureOf(QuotationMutation.reject),
    onCancel: () => Navigator.of(context).pop(),
    onSubmit: (submission) => unawaited(
      ref
          .read(quotationMutationControllerProvider.notifier)
          .reject(
            projectId: quotation.projectId,
            quotationId: quotation.id,
            reason: submission.values.get(_rejectReason) ?? '',
          ),
    ),
  ),
);

Future<Quotation?> showReviseQuotationDialog(
  BuildContext context,
  WidgetRef ref,
  Quotation quotation,
) => _show(
  context,
  ref,
  QuotationMutation.revise,
  (context, ref, state) => ConfirmActionDialog(
    title: 'Revise quotation',
    message: reviseConfirmMessage(quotation.status),
    summary: _summary(quotation),
    confirmLabel: 'Create revision',
    keyGenerator: ref.read(idempotencyKeyGeneratorProvider),
    isSubmitting: state.running == QuotationMutation.revise,
    failure: state.failureOf(QuotationMutation.revise),
    onCancel: () => Navigator.of(context).pop(),
    // Revise is not an idempotent endpoint; the key is not sent.
    onConfirm: (_) => unawaited(
      ref
          .read(quotationMutationControllerProvider.notifier)
          .revise(projectId: quotation.projectId, quotationId: quotation.id),
    ),
  ),
);

String _summary(Quotation q) =>
    '${q.quotationNumber} v${q.version} · ${q.projectName} · '
    '${formatMoney(q.grandTotal)}';

Future<Quotation?> _show(
  BuildContext context,
  WidgetRef ref,
  QuotationMutation mutation,
  Widget Function(
    BuildContext context,
    WidgetRef ref,
    QuotationMutationState state,
  )
  builder,
) {
  ref.read(quotationMutationControllerProvider.notifier).reset();
  return showRecordFormDialog<Quotation>(
    context: context,
    builder: (_) => _MutationDialog(mutation: mutation, builder: builder),
  );
}

/// Rebuilds a dialog with the write's progress and closes it, returning the
/// saved quotation, once the server confirms.
class _MutationDialog extends ConsumerWidget {
  const _MutationDialog({required this.mutation, required this.builder});

  final QuotationMutation mutation;
  final Widget Function(
    BuildContext context,
    WidgetRef ref,
    QuotationMutationState state,
  )
  builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(quotationMutationControllerProvider, (previous, next) {
      final saved = next.result;
      if (previous?.running == mutation &&
          next.completed == mutation &&
          saved != null) {
        Navigator.of(context).pop(saved);
      }
    });
    return builder(
      context,
      ref,
      ref.watch(quotationMutationControllerProvider),
    );
  }
}
