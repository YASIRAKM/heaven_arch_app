import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_enums.dart';
import 'package:heavens_architecture/features/equipment/presentation/providers/equipment_form_options_controller.dart';
import 'package:heavens_architecture/features/equipment/presentation/providers/equipment_mutation_controllers.dart';
import 'package:heavens_architecture/features/equipment/presentation/widgets/asset_expense_form.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/error_state.dart';
import 'package:heavens_architecture/shared/widgets/loading_state.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';

/// Opens the add form for [kind], or the correction form for [existing].
Future<AssetExpense?> showAssetExpenseEditor(
  BuildContext context, {
  required AssetExpenseKind kind,
  AssetExpense? existing,
  String? initialProjectId,
  String? initialProjectName,
}) => showRecordFormDialog<AssetExpense>(
  context: context,
  builder: (_) => AssetExpenseEditorDialog(
    kind: kind,
    existing: existing,
    initialProjectId: initialProjectId,
    initialProjectName: initialProjectName,
  ),
);

/// Opens the void confirmation, which asks for the audited reason.
Future<void> showVoidAssetExpense(
  BuildContext context, {
  required AssetExpense record,
}) => showRecordFormDialog<void>(
  context: context,
  builder: (_) => VoidAssetExpenseDialog(record: record),
);

void _closeWith<T>(BuildContext context, String message, [T? result]) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  Navigator.of(context).pop<T>(result);
  messenger?.showSnackBar(SnackBar(content: Text(message)));
}

Failure? _failureOf(AsyncValue<Object?> state) {
  final error = state.error;
  return error is Failure ? error : null;
}

class AssetExpenseEditorDialog extends ConsumerWidget {
  const AssetExpenseEditorDialog({
    required this.kind,
    this.existing,
    this.initialProjectId,
    this.initialProjectName,
    super.key,
  });

  final AssetExpenseKind kind;
  final AssetExpense? existing;
  final String? initialProjectId;
  final String? initialProjectName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final options = ref.watch(equipmentFormOptionsControllerProvider);
    final loaded = options.value;
    if (loaded == null) {
      return Dialog(
        child: SizedBox(
          height: 240,
          child: options.hasError
              ? ErrorState(
                  title: 'Could not open the form',
                  message: asyncErrorMessage(options.error),
                  retryLabel: 'Close',
                  onRetry: () => Navigator.of(context).pop(),
                )
              : const LoadingState(message: 'Loading form'),
        ),
      );
    }
    return _EditorForm(
      form: AssetExpenseForm(
        kind: kind,
        existing: existing,
        initialProjectId: initialProjectId,
        initialProjectName: initialProjectName,
        projects: loaded.projects,
        vehicles: loaded.vehicles,
        vendors: loaded.vendors,
        cashAccounts: loaded.cashAccounts,
      ),
    );
  }
}

class _EditorForm extends ConsumerWidget {
  const _EditorForm({required this.form});

  final AssetExpenseForm form;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(assetExpenseEditorControllerProvider);
    ref.listen(assetExpenseEditorControllerProvider, (previous, next) {
      if ((previous?.isLoading ?? false) && next.value != null) {
        _closeWith<AssetExpense>(context, 'Record saved.', next.value);
      }
    });
    final existing = form.existing;
    final controller = ref.read(assetExpenseEditorControllerProvider.notifier);
    return RecordFormDialog(
      title: form.title,
      note: existing == null
          ? 'Saving posts a cashbook outflow, or a vendor payable when owed. '
                'A project allocation also debits the project.'
          : 'The earlier postings are reversed and the corrected values '
                'posted. The original stays in the audit history.',
      fields: form.fields,
      initialValues: form.initialValues(today: DateOnly.from(DateTime.now())),
      submitLabel: existing == null ? 'Save record' : 'Save correction',
      keyGenerator: ref.read(idempotencyKeyGeneratorProvider),
      isSubmitting: state.isLoading,
      failure: _failureOf(state),
      onSubmit: (submission) {
        final draft = form.toDraft(submission.values);
        unawaited(
          existing == null
              ? controller.create(
                  draft: draft,
                  idempotencyKey: submission.idempotencyKey,
                )
              : controller.correct(expenseId: existing.id, draft: draft),
        );
      },
      onCancel: () => Navigator.of(context).pop(),
    );
  }
}

class VoidAssetExpenseDialog extends ConsumerWidget {
  const VoidAssetExpenseDialog({required this.record, super.key});

  final AssetExpense record;

  static const reason = TextAreaFieldSpec(
    key: 'reason',
    label: 'Reason',
    required: true,
    maxLength: 500,
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(voidAssetExpenseControllerProvider);
    ref.listen(voidAssetExpenseControllerProvider, (previous, next) {
      if ((previous?.isLoading ?? false) && (next.value ?? false)) {
        _closeWith<void>(context, 'Record voided.');
      }
    });
    return RecordFormDialog(
      title: 'Void record',
      subtitle: '${record.name} · ${formatMoney(record.amount)}',
      note:
          "Voiding reverses this record's cashbook or vendor posting and any "
          'project debit. The record stays in the history marked Voided.',
      fields: const [reason],
      submitLabel: 'Void record',
      keyGenerator: ref.read(idempotencyKeyGeneratorProvider),
      isSubmitting: state.isLoading,
      failure: _failureOf(state),
      onSubmit: (submission) => unawaited(
        ref
            .read(voidAssetExpenseControllerProvider.notifier)
            .voidRecord(
              expenseId: record.id,
              reason: submission.values.get(reason)?.trim() ?? '',
            ),
      ),
      onCancel: () => Navigator.of(context).pop(),
    );
  }
}
