import 'dart:async';

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cash_account.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_inputs.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_account_kind_view.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_direction_view.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_movement_links.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_view_mapper.dart';
import 'package:heavens_architecture/features/cashbook/presentation/providers/cashbook_mutations.dart';
import 'package:heavens_architecture/features/cashbook/presentation/widgets/cash_account_form.dart';
import 'package:heavens_architecture/features/cashbook/presentation/widgets/cash_entry_details_view.dart';
import 'package:heavens_architecture/features/cashbook/presentation/widgets/cash_entry_form.dart';
import 'package:heavens_architecture/features/cashbook/presentation/widgets/cash_transfer_form.dart';
import 'package:heavens_architecture/shared/widgets/module/form/confirm_action_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

// The cashbook write dialogs. Each binds one controller: it shows busy and
// failure state, keeps input on failure and closes only once the server
// confirms (`wiring.md`). Record and transfer send the form's idempotency
// key, one per submitted payload, so a retried money write cannot post
// twice. Account saves and reconcile are not idempotent on the server.

/// The failure a write controller reports, for the form's error display.
Failure? cashbookFailureOf(AsyncValue<Object?> state) =>
    state is AsyncError<Object?> && state.error is Failure
    ? state.error as Failure
    : null;

/// The value a write controller confirmed in this transition: the request
/// was in flight and the server answered.
T? confirmedCashbookWrite<T>(AsyncValue<T?>? previous, AsyncValue<T?> next) {
  if (previous == null || !previous.isLoading) return null;
  return next is AsyncData<T?> ? next.value : null;
}

List<ModuleOption<String>> _activeAccountOptions(List<CashAccount> accounts) =>
    [
      for (final a in accounts)
        if (a.isActive) ModuleOption(value: a.id, label: a.name),
    ];

String? _defaultAccountId(List<CashAccount> accounts) {
  for (final a in accounts) {
    if (a.isActive && a.isDefault) return a.id;
  }
  return null;
}

/// "Record cash movement". Returns the posted entry, or null when closed.
Future<CashbookEntry?> showCashEntryDialog(
  BuildContext context,
  WidgetRef ref, {
  required List<CashAccount> accounts,
  List<ModuleOption<String>> projects = const [],
}) {
  ref.read(cashEntryControllerProvider.notifier).reset();
  final keyGenerator = ref.read(idempotencyKeyGeneratorProvider);
  final form = CashEntryForm(
    accounts: _activeAccountOptions(accounts),
    projects: projects,
  );
  return showRecordFormDialog<CashbookEntry>(
    context: context,
    builder: (dialogContext) => Consumer(
      builder: (context, ref, _) {
        ref.listen(cashEntryControllerProvider, (previous, next) {
          final saved = confirmedCashbookWrite(previous, next);
          if (saved != null) Navigator.of(dialogContext).pop(saved);
        });
        final state = ref.watch(cashEntryControllerProvider);
        return RecordFormDialog(
          title: 'Record cash movement',
          note: CashEntryForm.note,
          fields: form.fields,
          initialValues: form.initialValues(
            today: DateTime.now(),
            defaultAccountId: _defaultAccountId(accounts),
          ),
          submitLabel: 'Record movement',
          keyGenerator: keyGenerator,
          isSubmitting: state.isLoading,
          failure: cashbookFailureOf(state),
          onSubmit: (submission) {
            final v = submission.values;
            final projectField = form.project;
            unawaited(
              ref
                  .read(cashEntryControllerProvider.notifier)
                  .submit(
                    draft: ManualCashEntryDraft(
                      accountId: v.get(form.account) ?? '',
                      entryDate: DateOnly.from(
                        v.get(form.entryDate) ?? DateTime.now(),
                      ),
                      direction: cashDirectionOf(
                        v.get(CashEntryForm.direction) ??
                            CashDirectionView.unknown,
                      ),
                      amount: v.get(CashEntryForm.amount) ?? Decimal.zero,
                      description: v.get(CashEntryForm.description) ?? '',
                      projectId: projectField == null
                          ? null
                          : v.get<String?>(projectField),
                    ),
                    key: submission.idempotencyKey,
                  ),
            );
          },
          onCancel: () => Navigator.of(dialogContext).pop(),
        );
      },
    ),
  );
}

/// "Transfer between accounts". Returns the two posted entries.
Future<List<CashbookEntry>?> showCashTransferDialog(
  BuildContext context,
  WidgetRef ref, {
  required List<CashAccount> accounts,
}) {
  ref.read(cashTransferControllerProvider.notifier).reset();
  final keyGenerator = ref.read(idempotencyKeyGeneratorProvider);
  final form = CashTransferForm(accounts: _activeAccountOptions(accounts));
  return showRecordFormDialog<List<CashbookEntry>>(
    context: context,
    builder: (dialogContext) => Consumer(
      builder: (context, ref, _) {
        ref.listen(cashTransferControllerProvider, (previous, next) {
          final saved = confirmedCashbookWrite(previous, next);
          if (saved != null) Navigator.of(dialogContext).pop(saved);
        });
        final state = ref.watch(cashTransferControllerProvider);
        return RecordFormDialog(
          title: 'Transfer between accounts',
          note: CashTransferForm.note,
          fields: form.fields,
          initialValues: form.initialValues(today: DateTime.now()),
          submitLabel: 'Transfer',
          keyGenerator: keyGenerator,
          isSubmitting: state.isLoading,
          failure: cashbookFailureOf(state),
          onSubmit: (submission) {
            final v = submission.values;
            unawaited(
              ref
                  .read(cashTransferControllerProvider.notifier)
                  .submit(
                    draft: CashTransferDraft(
                      fromAccountId: v.get(form.fromAccount) ?? '',
                      toAccountId: v.get(form.toAccount) ?? '',
                      transferDate: DateOnly.from(
                        v.get(form.transferDate) ?? DateTime.now(),
                      ),
                      amount: v.get(CashTransferForm.amount) ?? Decimal.zero,
                      description: v.get(CashTransferForm.description),
                    ),
                    key: submission.idempotencyKey,
                  ),
            );
          },
          onCancel: () => Navigator.of(dialogContext).pop(),
        );
      },
    ),
  );
}

/// "Add account" when [account] is null, otherwise "Edit account".
Future<CashAccount?> showCashAccountDialog(
  BuildContext context,
  WidgetRef ref, {
  CashAccount? account,
}) {
  ref.read(cashAccountFormControllerProvider.notifier).reset();
  final keyGenerator = ref.read(idempotencyKeyGeneratorProvider);
  final form = CashAccountForm();
  return showRecordFormDialog<CashAccount>(
    context: context,
    builder: (dialogContext) => Consumer(
      builder: (context, ref, _) {
        ref.listen(cashAccountFormControllerProvider, (previous, next) {
          final saved = confirmedCashbookWrite(previous, next);
          if (saved != null) Navigator.of(dialogContext).pop(saved);
        });
        final state = ref.watch(cashAccountFormControllerProvider);
        return RecordFormDialog(
          title: account == null ? 'Add cash account' : 'Edit cash account',
          subtitle: account?.name,
          fields: form.fields,
          initialValues: account == null
              ? form.newAccountValues(today: DateTime.now())
              : form.editValues(cashAccountViewData(account)),
          submitLabel: account == null ? 'Add account' : 'Save account',
          keyGenerator: keyGenerator,
          isSubmitting: state.isLoading,
          failure: cashbookFailureOf(state),
          // The endpoints are not idempotent; the form's key is not sent.
          onSubmit: (submission) {
            final v = submission.values;
            unawaited(
              ref
                  .read(cashAccountFormControllerProvider.notifier)
                  .save(
                    accountId: account?.id,
                    draft: CashAccountDraft(
                      name: v.get(CashAccountForm.name) ?? '',
                      type: cashAccountTypeOf(
                        v.get(CashAccountForm.type) ??
                            CashAccountKindView.unknown,
                      ),
                      openingBalance:
                          v.get(CashAccountForm.openingBalance) ?? Decimal.zero,
                      openingDate: DateOnly.from(
                        v.get(form.openingDate) ?? DateTime.now(),
                      ),
                      isDefault: v.get(CashAccountForm.isDefault) ?? false,
                      isActive: v.get(CashAccountForm.isActive) ?? true,
                    ),
                  ),
            );
          },
          onCancel: () => Navigator.of(dialogContext).pop(),
        );
      },
    ),
  );
}

/// Confirms marking [entryIds] reconciled. Returns the updated count.
Future<int?> showReconcileShownDialog(
  BuildContext context,
  WidgetRef ref, {
  required List<String> entryIds,
}) {
  ref.read(cashReconcileControllerProvider.notifier).reset();
  final keyGenerator = ref.read(idempotencyKeyGeneratorProvider);
  final count = entryIds.length;
  final noun = count == 1 ? 'movement' : 'movements';
  return showDialog<int>(
    context: context,
    builder: (dialogContext) => Consumer(
      builder: (context, ref, _) {
        ref.listen(cashReconcileControllerProvider, (previous, next) {
          final updated = confirmedCashbookWrite(previous, next);
          if (updated != null) Navigator.of(dialogContext).pop(updated);
        });
        final state = ref.watch(cashReconcileControllerProvider);
        return ConfirmActionDialog(
          title: 'Mark $count $noun reconciled?',
          message:
              'Marks the shown $noun as matched to the bank or cash count. '
              'Amounts and balances do not change.',
          confirmLabel: 'Mark reconciled',
          keyGenerator: keyGenerator,
          isSubmitting: state.isLoading,
          failure: cashbookFailureOf(state),
          // Reconcile is not idempotent; the dialog's key is not sent.
          onConfirm: (_) => unawaited(
            ref
                .read(cashReconcileControllerProvider.notifier)
                .reconcile(entryIds: entryIds, reconciled: true),
          ),
          onCancel: () => Navigator.of(dialogContext).pop(),
        );
      },
    ),
  );
}

/// One movement's details with the reconcile toggle. Returns the updated
/// count when the reconciliation changed.
Future<int?> showCashEntryDetailsDialog(
  BuildContext context,
  WidgetRef ref, {
  required CashbookEntry entry,
  required String? manageDisabledReason,
  VoidCallback? onOpenProject,
  List<CashLinkedMovementViewData> linked = const [],
  ValueChanged<String>? onOpenLinked,
}) {
  ref.read(cashReconcileControllerProvider.notifier).reset();
  return showRecordFormDialog<int>(
    context: context,
    builder: (dialogContext) => Consumer(
      builder: (context, ref, _) {
        ref.listen(cashReconcileControllerProvider, (previous, next) {
          final updated = confirmedCashbookWrite(previous, next);
          if (updated != null) Navigator.of(dialogContext).pop(updated);
        });
        final state = ref.watch(cashReconcileControllerProvider);
        final openProject = onOpenProject;
        return CashEntryDetailsView(
          entry: cashEntryViewData(entry),
          onClose: () => Navigator.of(dialogContext).pop(),
          isSubmitting: state.isLoading,
          failure: cashbookFailureOf(state),
          reconcileDisabledReason: manageDisabledReason,
          onToggleReconciled: manageDisabledReason != null
              ? null
              : () => unawaited(
                  ref
                      .read(cashReconcileControllerProvider.notifier)
                      .reconcile(
                        entryIds: [entry.id],
                        reconciled: !entry.isReconciled,
                      ),
                ),
          onOpenProject: openProject == null
              ? null
              : () {
                  Navigator.of(dialogContext).pop();
                  openProject();
                },
          linked: linked,
          onOpenLinked: onOpenLinked == null
              ? null
              : (id) {
                  // Close this movement first, so the linked one opens in
                  // its own dialog rather than stacking on top.
                  Navigator.of(dialogContext).pop();
                  onOpenLinked(id);
                },
        );
      },
    ),
  );
}
