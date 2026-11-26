import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/domain/entities/client_advance.dart';
import 'package:heavens_architecture/features/advances/domain/entities/employee_advance.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/party_search_params.dart';
import 'package:heavens_architecture/features/advances/presentation/providers/advances_mutations.dart';
import 'package:heavens_architecture/features/advances/presentation/providers/advances_queries.dart';
import 'package:heavens_architecture/features/advances/presentation/widgets/advance_forms.dart';
import 'package:heavens_architecture/features/advances/presentation/widgets/advance_labels.dart';
import 'package:heavens_architecture/features/advances/presentation/widgets/party_picker_dialog.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/state/async_write_state.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';

// The Advances write dialogs and pickers. Each write dialog binds one
// controller: it shows busy and failure state, keeps input on failure and
// closes only once the server confirms (`wiring.md`). The form gives each
// submit intent one idempotency key, reused when the same values are
// resubmitted, so a retried money write cannot post twice.

/// Record client cash received for [summary]'s project. Returns the
/// recorded receipt, or null when cancelled.
Future<ClientAdvance?> showRecordClientReceiptDialog(
  BuildContext context,
  WidgetRef ref, {
  required AdvanceProjectSummary summary,
  required List<CashAccountOption> accounts,
}) {
  ref.read(recordClientAdvanceControllerProvider.notifier).reset();
  final keyGenerator = ref.read(idempotencyKeyGeneratorProvider);
  final project = summary.project;
  return showRecordFormDialog<ClientAdvance>(
    context: context,
    builder: (dialogContext) => Consumer(
      builder: (context, ref, _) {
        ref.listen(recordClientAdvanceControllerProvider, (previous, next) {
          final saved = confirmedValue(previous, next);
          if (saved != null) Navigator.of(dialogContext).pop(saved);
        });
        final state = ref.watch(recordClientAdvanceControllerProvider);
        return RecordFormDialog(
          title: 'Record client receipt',
          subtitle: '${project.clientName} · ${project.name}',
          note:
              'Confirmed receipts create a cashbook inflow and project credit. '
              'A quotation link is not proof of receipt.',
          fields: AdvanceFormFields.clientReceipt(accounts),
          initialValues: AdvanceFormFields.initialClientReceipt(
            partyLabel: '${project.clientName} · ${project.name}',
            today: DateTime.now(),
          ),
          submitLabel: 'Record receipt',
          keyGenerator: keyGenerator,
          isSubmitting: state.isLoading,
          failure: failureOf(state),
          onSubmit: (submission) => unawaited(
            ref
                .read(recordClientAdvanceControllerProvider.notifier)
                .record(
                  projectId: project.id,
                  draft: AdvanceFormFields.clientDraftOf(submission.values),
                  key: submission.idempotencyKey,
                ),
          ),
          onCancel: () => Navigator.of(dialogContext).pop(),
        );
      },
    ),
  );
}

/// Pay a salary advance to [employee]. Returns the paid advance.
Future<EmployeeAdvance?> showPayEmployeeAdvanceDialog(
  BuildContext context,
  WidgetRef ref, {
  required AdvanceEmployee employee,
  required List<CashAccountOption> accounts,
}) {
  ref.read(payEmployeeAdvanceControllerProvider.notifier).reset();
  final keyGenerator = ref.read(idempotencyKeyGeneratorProvider);
  return showRecordFormDialog<EmployeeAdvance>(
    context: context,
    builder: (dialogContext) => Consumer(
      builder: (context, ref, _) {
        ref.listen(payEmployeeAdvanceControllerProvider, (previous, next) {
          final saved = confirmedValue(previous, next);
          if (saved != null) Navigator.of(dialogContext).pop(saved);
        });
        final state = ref.watch(payEmployeeAdvanceControllerProvider);
        return RecordFormDialog(
          title: 'Issue employee advance',
          subtitle:
              '${employee.fullName} · outstanding '
              '${formatMoney(employee.openAdvances)}',
          note:
              'Paying an advance is a cashbook outflow and adds to the '
              "employee's outstanding balance. Payroll generated for a week "
              'ending on or after the issue date deducts it. It is never '
              'project credit.',
          fields: AdvanceFormFields.employeeAdvance(accounts),
          initialValues: AdvanceFormFields.initialEmployeeAdvance(
            partyLabel: employee.fullName,
            today: DateTime.now(),
          ),
          submitLabel: 'Pay advance',
          keyGenerator: keyGenerator,
          isSubmitting: state.isLoading,
          failure: failureOf(state),
          onSubmit: (submission) => unawaited(
            ref
                .read(payEmployeeAdvanceControllerProvider.notifier)
                .pay(
                  employeeId: employee.id,
                  draft: AdvanceFormFields.employeeDraftOf(submission.values),
                  key: submission.idempotencyKey,
                ),
          ),
          onCancel: () => Navigator.of(dialogContext).pop(),
        );
      },
    ),
  );
}

/// Cancel an open, unrecovered advance with an audited reason. Returns the
/// cancelled advance.
Future<EmployeeAdvance?> showCancelEmployeeAdvanceDialog(
  BuildContext context,
  WidgetRef ref, {
  required EmployeeAdvance advance,
}) {
  ref.read(cancelEmployeeAdvanceControllerProvider.notifier).reset();
  final keyGenerator = ref.read(idempotencyKeyGeneratorProvider);
  return showRecordFormDialog<EmployeeAdvance>(
    context: context,
    builder: (dialogContext) => Consumer(
      builder: (context, ref, _) {
        ref.listen(cancelEmployeeAdvanceControllerProvider, (previous, next) {
          final saved = confirmedValue(previous, next);
          if (saved != null) Navigator.of(dialogContext).pop(saved);
        });
        final state = ref.watch(cancelEmployeeAdvanceControllerProvider);
        return RecordFormDialog(
          title: 'Cancel advance of ${formatMoney(advance.amount)}?',
          note:
              'The cash outflow is reversed in the cashbook and the advance '
              'stops counting toward the outstanding balance. An advance '
              'already in a payroll payment cannot be cancelled here.',
          fields: const [AdvanceFormFields.cancelReason],
          submitLabel: 'Cancel advance',
          keyGenerator: keyGenerator,
          isSubmitting: state.isLoading,
          failure: failureOf(state),
          // The endpoint is not idempotent; the form's key is not sent.
          onSubmit: (submission) => unawaited(
            ref
                .read(cancelEmployeeAdvanceControllerProvider.notifier)
                .cancel(
                  employeeId: advance.employeeId,
                  advanceId: advance.id,
                  reason:
                      submission.values.get(AdvanceFormFields.cancelReason) ??
                      '',
                ),
          ),
          onCancel: () => Navigator.of(dialogContext).pop(),
        );
      },
    ),
  );
}

/// Choose a project for client receipts. Returns its id.
Future<String?> showProjectPicker(BuildContext context) => showDialog<String>(
  context: context,
  builder: (_) => const _ProjectPicker(),
);

/// Choose an employee for salary advances. Inactive employees are listed
/// with a badge so their open advances can be viewed and cancelled; paying
/// them stays disabled on the page. Returns their id.
Future<String?> showEmployeePicker(BuildContext context) => showDialog<String>(
  context: context,
  builder: (_) => const _EmployeePicker(),
);

class _ProjectPicker extends ConsumerStatefulWidget {
  const _ProjectPicker();

  @override
  ConsumerState<_ProjectPicker> createState() => _ProjectPickerState();
}

class _ProjectPickerState extends ConsumerState<_ProjectPicker> {
  PartySearchParams _params = const PartySearchParams();

  @override
  Widget build(BuildContext context) {
    final results = ref.watch(advanceProjectsProvider(_params));
    return PartyPickerDialog(
      title: 'Choose project',
      searchHint: 'Search project, client or site',
      initialSearch: _params.search ?? '',
      results: results.whenData(
        (page) => page.map(
          (p) => PartyOption(
            id: p.id,
            title: p.name,
            subtitle: '${p.clientName} · ${p.status.label}',
          ),
        ),
      ),
      onSearchChanged: (text) => setState(
        () => _params = PartySearchParams(search: text.isEmpty ? null : text),
      ),
      onPageChanged: (page) => setState(
        () => _params = PartySearchParams(search: _params.search, page: page),
      ),
      onRetry: () => ref.invalidate(advanceProjectsProvider(_params)),
      onSelected: (option) => Navigator.of(context).pop(option.id),
      onClose: () => Navigator.of(context).pop(),
    );
  }
}

class _EmployeePicker extends ConsumerStatefulWidget {
  const _EmployeePicker();

  @override
  ConsumerState<_EmployeePicker> createState() => _EmployeePickerState();
}

class _EmployeePickerState extends ConsumerState<_EmployeePicker> {
  PartySearchParams _params = const PartySearchParams();

  @override
  Widget build(BuildContext context) {
    final results = ref.watch(advanceEmployeesProvider(_params));
    return PartyPickerDialog(
      title: 'Choose employee',
      searchHint: 'Search employee or role',
      initialSearch: _params.search ?? '',
      results: results.whenData(
        (page) => page.map(
          (e) => PartyOption(
            id: e.id,
            title: e.fullName,
            badge: e.isActive ? null : 'Inactive',
            subtitle: [
              ?e.role,
              'Outstanding ${formatMoney(e.openAdvances)}',
            ].join(' · '),
          ),
        ),
      ),
      onSearchChanged: (text) => setState(
        () => _params = PartySearchParams(search: text.isEmpty ? null : text),
      ),
      onPageChanged: (page) => setState(
        () => _params = PartySearchParams(search: _params.search, page: page),
      ),
      onRetry: () => ref.invalidate(advanceEmployeesProvider(_params)),
      onSelected: (option) => Navigator.of(context).pop(option.id),
      onClose: () => Navigator.of(context).pop(),
    );
  }
}
