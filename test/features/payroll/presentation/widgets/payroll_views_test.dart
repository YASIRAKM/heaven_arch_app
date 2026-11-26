import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_deduction.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_payment.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_detail.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_list_query.dart';
import 'package:heavens_architecture/features/payroll/presentation/widgets/payroll_deduction_detail_view.dart';
import 'package:heavens_architecture/features/payroll/presentation/widgets/payroll_deductions_list_view.dart';
import 'package:heavens_architecture/features/payroll/presentation/widgets/payroll_payment_line_view.dart';
import 'package:heavens_architecture/features/payroll/presentation/widgets/payroll_run_detail_view.dart';
import 'package:heavens_architecture/features/payroll/presentation/widgets/payroll_runs_list_view.dart';

import '../../../../helpers/async_values.dart';
import '../../../../helpers/layout_matrix.dart';
import '../../../../helpers/pump_app.dart';
import '../../helpers/payroll_scroll.dart';
import '../../payroll_test_data.dart';

void main() {
  final detail = runDetail();
  final run = detail.run;
  final line = detail.payments.first;

  Widget runsList({
    AsyncValue<Paged<PayrollRun>>? runs,
    ValueChanged<PayrollRun>? onOpenRun,
    ValueChanged<PayrollRunFilter>? onFilterChanged,
    ValueChanged<PayrollListView>? onViewChanged,
    VoidCallback? onRetry,
    VoidCallback? onGenerate,
  }) => Scaffold(
    body: PayrollRunsListView(
      runs: runs ?? AsyncData(onePage([run])),
      filter: PayrollRunFilter.all,
      onViewChanged: onViewChanged ?? (_) {},
      onFilterChanged: onFilterChanged ?? (_) {},
      onPageChanged: (_) {},
      onOpenRun: onOpenRun ?? (_) {},
      onRetry: onRetry ?? () {},
      onGenerate: onGenerate,
      generateDisabledReason: onGenerate == null ? 'Not allowed' : null,
    ),
  );

  Widget detailView({
    AsyncValue<PayrollRunDetail>? value,
    ValueChanged<PayrollPayment>? onReviewLine,
    VoidCallback? onApprove,
    VoidCallback? onBack,
  }) => Scaffold(
    body: PayrollRunDetailView(
      detail: value ?? AsyncData(detail),
      onRetry: () {},
      onBack: onBack ?? () {},
      onReviewLine: onReviewLine ?? (_) {},
      onApprove: onApprove,
    ),
  );

  Widget deductionsList(AsyncValue<Paged<PayrollDeduction>> value) => Scaffold(
    body: PayrollDeductionsListView(
      deductions: value,
      onViewChanged: (_) {},
      onPageChanged: (_) {},
      onOpenDeduction: (_) {},
      onRetry: () {},
      onAdd: () {},
    ),
  );

  Widget lineView(
    PayrollPayment payment, {
    VoidCallback? onMarkPaid,
    VoidCallback? onCancel,
    ValueChanged<String>? onOpenProject,
  }) => Scaffold(
    body: PayrollPaymentLineView(
      payment: payment,
      weekLabel: 'Week',
      onClose: () {},
      onMarkPaid: onMarkPaid,
      onCancelPayment: onCancel,
      onOpenProject: onOpenProject,
    ),
  );

  group('PayrollRunsListView', () {
    testWidgets('shows loading', (tester) async {
      await tester.pumpApp(
        runsList(runs: const AsyncLoading<Paged<PayrollRun>>()),
      );

      expect(find.byType(CircularProgressIndicator), findsWidgets);
    });

    testWidgets('shows an error with a retry that fires', (tester) async {
      var retried = 0;
      await tester.pumpApp(
        runsList(
          runs: const AsyncError<Paged<PayrollRun>>(
            Failure.network(),
            StackTrace.empty,
          ),
          onRetry: () => retried++,
        ),
      );

      await revealPayroll(tester, find.text('Try again'));
      await tester.tap(find.text('Try again').first);

      expect(retried, 1);
    });

    testWidgets('shows the empty state', (tester) async {
      await tester.pumpApp(runsList(runs: AsyncData(onePage(const []))));

      expect(find.text('No payroll runs yet'), findsOneWidget);
    });

    testWidgets('keeps rows on screen while refreshing', (tester) async {
      await tester.pumpApp(
        runsList(runs: refreshingValue(onePage([run]))),
      );

      await revealPayroll(tester, find.text('Review run'));
      expect(find.text('Review run'), findsWidgets);
    });

    testWidgets('reports the run to open', (tester) async {
      PayrollRun? opened;
      tester.view.physicalSize = const Size(400, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpApp(runsList(onOpenRun: (r) => opened = r));

      await revealPayroll(tester, find.text('Review run'));
      await tester.tap(find.text('Review run').first);

      expect(opened, run);
    });

    testWidgets('reports the chosen status filter', (tester) async {
      PayrollRunFilter? chosen;
      await tester.pumpApp(runsList(onFilterChanged: (f) => chosen = f));

      final chip = find.widgetWithText(ChoiceChip, 'Cancelled');
      await revealPayroll(tester, chip);
      await tester.tap(chip);

      expect(chosen, PayrollRunFilter.cancelled);
    });

    testWidgets('reports the deductions view', (tester) async {
      PayrollListView? chosen;
      await tester.pumpApp(runsList(onViewChanged: (v) => chosen = v));

      await tester.tap(find.text('Deductions'));

      expect(chosen, PayrollListView.deductions);
    });

    testWidgets('fires generate when allowed', (tester) async {
      var generated = 0;
      await tester.pumpApp(runsList(onGenerate: () => generated++));

      await tester.tap(find.text('Generate draft').first);

      expect(generated, 1);
    });

    testLayoutMatrix('the run list', runsList);
  });

  group('PayrollRunDetailView', () {
    testWidgets('shows loading', (tester) async {
      await tester.pumpApp(
        detailView(value: const AsyncLoading<PayrollRunDetail>()),
      );

      expect(find.text('Loading payroll run'), findsWidgets);
    });

    testWidgets('a missing run offers Back instead of retry', (tester) async {
      var back = 0;
      await tester.pumpApp(
        detailView(
          value: const AsyncError<PayrollRunDetail>(
            Failure.notFound(message: 'Payroll run not found'),
            StackTrace.empty,
          ),
          onBack: () => back++,
        ),
      );

      await tester.tap(find.text('Back to payroll'));

      expect(back, 1);
      expect(find.text('Try again'), findsNothing);
    });

    testWidgets('a failed refresh keeps the lines with the message', (
      tester,
    ) async {
      await tester.pumpApp(
        detailView(
          value: failedRefreshValue(detail, const Failure.network()),
        ),
      );

      expect(find.text('No internet connection'), findsOneWidget);
      await revealPayroll(tester, find.text('Employee lines'));
      expect(find.text('Employee lines'), findsOneWidget);
    });

    testWidgets('shows a run with no lines as empty', (tester) async {
      await tester.pumpApp(
        detailView(value: AsyncData(detail.copyWith(payments: const []))),
      );

      expect(find.text('No employee lines'), findsOneWidget);
    });

    testWidgets('approve and review line fire their callbacks', (
      tester,
    ) async {
      var approved = 0;
      PayrollPayment? reviewed;
      tester.view.physicalSize = const Size(400, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpApp(
        detailView(
          onApprove: () => approved++,
          onReviewLine: (p) => reviewed = p,
        ),
      );

      await tester.tap(find.text('Approve run'));
      await revealPayroll(tester, find.text('Review line'));
      await tester.tap(find.text('Review line').first);

      expect(approved, 1);
      expect(reviewed, line);
    });

    testWidgets('hides approve when the page gives no callback', (
      tester,
    ) async {
      await tester.pumpApp(detailView());

      expect(find.text('Approve run'), findsNothing);
    });

    testLayoutMatrix('the run detail', detailView);
  });

  group('PayrollPaymentLineView', () {
    testWidgets('offers mark paid and cancel when the page allows them', (
      tester,
    ) async {
      var paid = 0;
      var cancelled = 0;
      await tester.pumpApp(
        lineView(
          line,
          onMarkPaid: () => paid++,
          onCancel: () => cancelled++,
        ),
      );

      await tester.tap(find.textContaining('Mark paid ₹'));
      await tester.tap(find.text('Cancel payment'));

      expect(paid, 1);
      expect(cancelled, 1);
    });

    testWidgets('shows how a paid line was paid', (tester) async {
      await tester.pumpApp(
        lineView(
          line.copyWith(
            status: PayrollPaymentStatus.paid,
            paymentMode: PayrollPaymentMode.upi,
            paymentReference: 'UPI-1793039277',
            paidDate: DateTime.utc(2023, 2, 13),
          ),
        ),
      );

      expect(find.text('Payment'), findsOneWidget);
      expect(find.text('UPI'), findsOneWidget);
      expect(find.text('UPI-1793039277'), findsOneWidget);
      expect(find.textContaining('Mark paid'), findsNothing);
    });

    testWidgets('reports the project of an allocation', (tester) async {
      String? project;
      await tester.pumpApp(lineView(line, onOpenProject: (id) => project = id));

      await tester.ensureVisible(find.text('Open project'));
      await tester.tap(find.text('Open project'));

      expect(project, line.allocations.first.projectId);
    });

    testLayoutMatrix(
      'the payment line',
      () => lineView(line, onMarkPaid: () {}, onCancel: () {}),
    );
  });

  group('PayrollDeductionsListView', () {
    testWidgets('shows the deductions', (tester) async {
      await tester.pumpApp(deductionsList(AsyncData(onePage([deduction()]))));

      expect(find.text('Damaged tool'), findsWidgets);
      expect(find.text('Not applied'), findsWidgets);
    });

    testWidgets('shows the empty state', (tester) async {
      await tester.pumpApp(deductionsList(AsyncData(onePage(const []))));

      expect(find.text('No deductions yet'), findsOneWidget);
    });

    testLayoutMatrix(
      'the deduction list',
      () => deductionsList(AsyncData(onePage([deduction()]))),
    );
  });

  group('PayrollDeductionDetailView', () {
    testWidgets('an applied deduction offers no edit or delete', (
      tester,
    ) async {
      await tester.pumpApp(
        Scaffold(
          body: PayrollDeductionDetailView(
            deduction: deduction(appliedToPaymentId: 'p1'),
            onClose: () {},
          ),
        ),
      );

      expect(find.textContaining('can no longer be changed'), findsOneWidget);
      expect(find.text('Edit deduction'), findsNothing);
      expect(find.text('Delete'), findsNothing);
    });

    testWidgets('edit and delete fire when allowed', (tester) async {
      var edits = 0;
      var deletes = 0;
      await tester.pumpApp(
        Scaffold(
          body: PayrollDeductionDetailView(
            deduction: deduction(),
            onClose: () {},
            onEdit: () => edits++,
            onDelete: () => deletes++,
          ),
        ),
      );

      await tester.tap(find.text('Edit deduction'));
      await tester.tap(find.text('Delete'));

      expect(edits, 1);
      expect(deletes, 1);
    });
  });
}
