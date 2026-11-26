import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/features/payroll/domain/calculations/payroll_week.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_deduction.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_lookups.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_payment.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/presentation/forms/payroll_form_specs.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_action_result.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_labels.dart';
import 'package:heavens_architecture/features/payroll/presentation/pages/payroll_action_dialogs.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_deduction_actions_controller.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_lookup_providers.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_run_actions_controller.dart';
import 'package:heavens_architecture/features/payroll/presentation/widgets/payroll_deduction_detail_view.dart';
import 'package:heavens_architecture/features/payroll/presentation/widgets/payroll_payment_line_view.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';

/// What the user chose on a payment line or deduction dialog.
enum PayrollLineChoice { markPaid, cancel, cashbook, project, edit, delete }

/// A [PayrollLineChoice] with the project it concerns, if any.
typedef PayrollLineSelection = ({PayrollLineChoice choice, String? projectId});

/// Opens each payroll dialog and binds it to its controller. Every write is
/// confirmed by the server before a dialog closes with a result.
abstract final class PayrollFlows {
  static Future<PayrollActionResult?> generate(
    BuildContext context,
    WidgetRef ref, {
    required PayrollWeekDay startsOn,
    required List<PayrollEmployeeOption> employees,
    DateTime? suggestedWeek,
  }) {
    ref.read(payrollRunActionsControllerProvider.notifier).reset();
    final weekSpec = PayrollFormSpecs.week(
      startsOn: startsOn,
      today: DateTime.now(),
      include: suggestedWeek,
    );
    final employeeSpec = PayrollFormSpecs.generateEmployee(employees);
    final suggested = suggestedWeek == null
        ? null
        : PayrollWeek.startOf(suggestedWeek, startsOn);
    return showRecordFormDialog<PayrollActionResult>(
      context: context,
      builder: (_) => PayrollActionFormDialog(
        provider: payrollRunActionsControllerProvider,
        title: 'Generate payroll draft',
        subtitle: 'A snapshot from attendance and People pay settings',
        note:
            'Generating a week that already has a draft adds only the '
            'employees missing from it. A week that is already approved or '
            'paid is opened unchanged; nothing is generated. Nothing is '
            'posted until lines are marked paid.',
        fields: (_) => [weekSpec, employeeSpec, PayrollFormSpecs.notes],
        initialValues: const RecordFormValues.empty().set(weekSpec, suggested),
        submitLabel: 'Generate draft',
        onSubmit: (ref, submission) {
          final employeeId = submission.values.get(employeeSpec);
          unawaited(
            ref
                .read(payrollRunActionsControllerProvider.notifier)
                .generate(
                  GeneratePayrollParams(
                    weekStart: submission.values.get(weekSpec)!,
                    employeeIds: employeeId == null ? null : [employeeId],
                    notes: submission.values.get(PayrollFormSpecs.notes),
                    idempotencyKey: submission.idempotencyKey,
                  ),
                ),
          );
        },
      ),
    );
  }

  static Future<PayrollActionResult?> addMissingEmployees(
    BuildContext context,
    WidgetRef ref,
    PayrollRun run,
  ) {
    ref.read(payrollRunActionsControllerProvider.notifier).reset();
    return showRecordFormDialog<PayrollActionResult>(
      context: context,
      builder: (_) => PayrollActionConfirmDialog(
        provider: payrollRunActionsControllerProvider,
        title: 'Add missing employees?',
        message:
            'Adds employees who now have attendance, open advances or '
            'approved deductions in this week. Existing lines are kept '
            'unchanged.',
        summary: PayrollFormat.week(run.weekStart, run.weekEnd),
        confirmLabel: 'Add missing employees',
        onConfirm: (ref, key) => unawaited(
          ref
              .read(payrollRunActionsControllerProvider.notifier)
              .generate(
                GeneratePayrollParams(
                  weekStart: run.weekStart,
                  idempotencyKey: key,
                ),
              ),
        ),
      ),
    );
  }

  static Future<PayrollActionResult?> approve(
    BuildContext context,
    WidgetRef ref,
    PayrollRun run,
  ) {
    ref.read(payrollRunActionsControllerProvider.notifier).reset();
    return showRecordFormDialog<PayrollActionResult>(
      context: context,
      builder: (_) => PayrollActionConfirmDialog(
        provider: payrollRunActionsControllerProvider,
        title: 'Approve payroll run?',
        message:
            'Approval locks this snapshot. It is not a payment: each line is '
            'paid separately, which records its cashbook outflow and project '
            'labour debit.',
        summary:
            '${PayrollFormat.week(run.weekStart, run.weekEnd)} · '
            '${run.paymentCount} lines · net ${formatMoney(run.totalNetPay)}',
        confirmLabel: 'Approve run',
        onConfirm: (ref, key) => unawaited(
          ref
              .read(payrollRunActionsControllerProvider.notifier)
              .approve(
                ApprovePayrollRunParams(runId: run.id, idempotencyKey: key),
              ),
        ),
      ),
    );
  }

  static Future<PayrollActionResult?> markPaid(
    BuildContext context,
    WidgetRef ref,
    PayrollPayment payment,
  ) {
    ref.read(payrollRunActionsControllerProvider.notifier).reset();
    return showRecordFormDialog<PayrollActionResult>(
      context: context,
      builder: (_) => PayrollActionFormDialog(
        provider: payrollRunActionsControllerProvider,
        title: 'Mark paid',
        subtitle:
            '${payment.employeeName} · net ${formatMoney(payment.netPay)}',
        note:
            'Records one cashbook outflow of ${formatMoney(payment.netPay)} '
            "and debits this line's labour to its projects. It cannot be "
            'cancelled afterwards.',
        fields: (ref) => [
          PayrollFormSpecs.paidDate,
          PayrollFormSpecs.mode,
          _cashAccountSpec(ref),
          PayrollFormSpecs.paymentReference,
        ],
        submitLabel: 'Mark paid',
        onSubmit: (ref, submission) {
          final values = submission.values;
          unawaited(
            ref
                .read(payrollRunActionsControllerProvider.notifier)
                .markPaid(
                  MarkPayrollPaymentPaidParams(
                    paymentId: payment.id,
                    paidDate: values.get(PayrollFormSpecs.paidDate),
                    mode: values.get(PayrollFormSpecs.mode)!,
                    cashAccountId: values.get(
                      PayrollFormSpecs.cashAccount(const []),
                    ),
                    paymentReference: values.get(
                      PayrollFormSpecs.paymentReference,
                    ),
                    idempotencyKey: submission.idempotencyKey,
                  ),
                  runId: payment.payrollRunId,
                ),
          );
        },
      ),
    );
  }

  static Future<PayrollActionResult?> cancelPayment(
    BuildContext context,
    WidgetRef ref,
    PayrollPayment payment,
  ) {
    ref.read(payrollRunActionsControllerProvider.notifier).reset();
    return showRecordFormDialog<PayrollActionResult>(
      context: context,
      builder: (_) => PayrollActionFormDialog(
        provider: payrollRunActionsControllerProvider,
        title: 'Cancel payment',
        subtitle:
            '${payment.employeeName} · net ${formatMoney(payment.netPay)}',
        note:
            'The line is removed from the run totals and its advances and '
            'deductions are released for a later week. Nothing is posted.',
        fields: (_) => const [PayrollFormSpecs.cancelReason],
        submitLabel: 'Cancel payment',
        onSubmit: (ref, submission) => unawaited(
          ref
              .read(payrollRunActionsControllerProvider.notifier)
              .cancelPayment(
                CancelPayrollPaymentParams(
                  paymentId: payment.id,
                  reason: submission.values.get(PayrollFormSpecs.cancelReason)!,
                ),
                runId: payment.payrollRunId,
              ),
        ),
      ),
    );
  }

  /// Shows one payment line; returns what the user chose next.
  static Future<PayrollLineSelection?> reviewLine(
    BuildContext context, {
    required PayrollRun run,
    required PayrollPayment payment,
    required bool canMarkPaid,
    required bool canCancel,
  }) => showRecordFormDialog<PayrollLineSelection>(
    context: context,
    builder: (dialogContext) {
      void choose(PayrollLineChoice choice, [String? projectId]) =>
          Navigator.of(
            dialogContext,
          ).pop((choice: choice, projectId: projectId));
      return PayrollPaymentLineView(
        payment: payment,
        weekLabel: PayrollFormat.week(run.weekStart, run.weekEnd),
        onClose: () => Navigator.of(dialogContext).pop(),
        onMarkPaid: canMarkPaid
            ? () => choose(PayrollLineChoice.markPaid)
            : null,
        onCancelPayment: canCancel
            ? () => choose(PayrollLineChoice.cancel)
            : null,
        onOpenProject: (id) => choose(PayrollLineChoice.project, id),
        onOpenCashbook: payment.status == PayrollPaymentStatus.paid
            ? () => choose(PayrollLineChoice.cashbook)
            : null,
      );
    },
  );

  /// Shows one deduction; returns edit or delete when chosen.
  static Future<PayrollLineSelection?> reviewDeduction(
    BuildContext context, {
    required PayrollDeduction deduction,
    required bool canChange,
  }) => showRecordFormDialog<PayrollLineSelection>(
    context: context,
    builder: (dialogContext) {
      void choose(PayrollLineChoice choice) =>
          Navigator.of(dialogContext).pop((choice: choice, projectId: null));
      return PayrollDeductionDetailView(
        deduction: deduction,
        onClose: () => Navigator.of(dialogContext).pop(),
        onEdit: canChange ? () => choose(PayrollLineChoice.edit) : null,
        onDelete: canChange ? () => choose(PayrollLineChoice.delete) : null,
      );
    },
  );

  /// Adds a deduction, or edits [existing] (the employee is then fixed).
  static Future<PayrollActionResult?> deductionForm(
    BuildContext context,
    WidgetRef ref, {
    PayrollDeduction? existing,
  }) {
    ref.read(payrollDeductionActionsControllerProvider.notifier).reset();
    final editing = existing != null;
    final initial = existing == null
        ? const RecordFormValues.empty()
        : const RecordFormValues.empty()
              .set(
                PayrollFormSpecs.deductionEmployee(const []),
                existing.employeeId,
              )
              .set(PayrollFormSpecs.deductionDate, existing.deductionDate)
              .set(PayrollFormSpecs.amount, existing.amount)
              .set(PayrollFormSpecs.deductionReason, existing.reason)
              .set(PayrollFormSpecs.isApproved, existing.isApproved);
    return showRecordFormDialog<PayrollActionResult>(
      context: context,
      builder: (_) => PayrollActionFormDialog(
        provider: payrollDeductionActionsControllerProvider,
        title: editing ? 'Edit deduction' : 'Add deduction',
        subtitle: editing ? existing.employeeName : null,
        note: 'Deductions reduce net pay in the payroll week of their date.',
        fields: (ref) => [
          _deductionEmployeeSpec(ref, existing),
          PayrollFormSpecs.deductionDate,
          PayrollFormSpecs.amount,
          PayrollFormSpecs.deductionReason,
          PayrollFormSpecs.isApproved,
        ],
        initialValues: initial,
        submitLabel: editing ? 'Save deduction' : 'Add deduction',
        onSubmit: (ref, submission) {
          final values = submission.values;
          final input = PayrollDeductionInput(
            employeeId: values.get(
              PayrollFormSpecs.deductionEmployee(const []),
            )!,
            deductionDate: values.get(PayrollFormSpecs.deductionDate)!,
            amount: values.get(PayrollFormSpecs.amount)!,
            reason: values.get(PayrollFormSpecs.deductionReason)!,
            isApproved: values.get(PayrollFormSpecs.isApproved)!,
          );
          final notifier = ref.read(
            payrollDeductionActionsControllerProvider.notifier,
          );
          unawaited(
            existing == null
                ? notifier.create(input)
                : notifier.update(
                    UpdatePayrollDeductionParams(
                      deductionId: existing.id,
                      input: input,
                    ),
                  ),
          );
        },
      ),
    );
  }

  static Future<PayrollActionResult?> deleteDeduction(
    BuildContext context,
    WidgetRef ref,
    PayrollDeduction deduction,
  ) {
    ref.read(payrollDeductionActionsControllerProvider.notifier).reset();
    return showRecordFormDialog<PayrollActionResult>(
      context: context,
      builder: (_) => PayrollActionConfirmDialog(
        provider: payrollDeductionActionsControllerProvider,
        title: 'Delete deduction?',
        message:
            'The deduction is removed and will not be applied to any payroll '
            'week.',
        summary:
            '${deduction.employeeName} · ${formatDate(deduction.deductionDate)} '
            '· ${formatMoney(deduction.amount)}',
        confirmLabel: 'Delete deduction',
        // DELETE is not idempotent in the API, so the key is not sent.
        onConfirm: (ref, _) => unawaited(
          ref
              .read(payrollDeductionActionsControllerProvider.notifier)
              .delete(deduction.id),
        ),
      ),
    );
  }

  static String? _accountsNote(AsyncValue<List<PayrollCashAccount>> accounts) =>
      switch (accounts) {
        AsyncData() => null,
        AsyncError() =>
          'Accounts could not be loaded; leave empty to use the default '
              'account.',
        _ => 'Loading accounts…',
      };

  static SelectFieldSpec<String> _cashAccountSpec(WidgetRef ref) {
    final accounts = ref.watch(payrollCashAccountsProvider);
    return PayrollFormSpecs.cashAccount(
      accounts.value ?? const [],
      unavailableReason: _accountsNote(accounts),
    );
  }

  static SelectFieldSpec<String> _deductionEmployeeSpec(
    WidgetRef ref,
    PayrollDeduction? existing,
  ) {
    final employees = ref.watch(payrollEmployeeOptionsProvider).value ?? [];
    // An edited deduction may belong to an employee who is no longer active
    // or not on the first page; keep them selectable so the form can show
    // the current value.
    final withExisting = [
      if (existing != null &&
          !employees.any((e) => e.id == existing.employeeId))
        PayrollEmployeeOption(
          id: existing.employeeId,
          fullName: existing.employeeName,
        ),
      ...employees,
    ];
    return PayrollFormSpecs.deductionEmployee(
      withExisting,
      readOnly: existing != null,
    );
  }
}
