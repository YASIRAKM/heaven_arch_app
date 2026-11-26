import 'dart:async';

import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_deduction.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_payment.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_detail.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_action_result.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_list_query.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_deduction_actions_controller.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_deductions_controller.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_providers.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_run_actions_controller.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_run_detail_controller.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_runs_controller.dart';
import 'package:mocktail/mocktail.dart';

import '../../payroll_test_data.dart';

const _invalid = Failure.invalidState(
  message: 'Approve the payroll run before marking payments paid.',
  code: 'INVALID_STATE',
);
const _validation = Failure.validation(
  message: 'Validation failed',
  fields: {
    'reason': ['Reason is required.'],
  },
);

void main() {
  late MockPayrollRunRepository runs;
  late MockPayrollDeductionRepository deductions;
  late ProviderContainer c;

  final detail = runDetail();
  final runId = detail.run.id;
  final payment = detail.payments.first;
  const runsQuery = PayrollRunsQuery();

  setUpAll(registerPayrollFallbacks);

  setUp(() {
    runs = MockPayrollRunRepository();
    deductions = MockPayrollDeductionRepository();
    when(() => runs.listRuns(any())).thenAnswer(
      (_) async => Right<Failure, Paged<PayrollRun>>(onePage([detail.run])),
    );
    when(
      () => runs.getRun(any()),
    ).thenAnswer((_) async => Right<Failure, PayrollRunDetail>(detail));
    when(() => deductions.listDeductions(any())).thenAnswer(
      (_) async =>
          Right<Failure, Paged<PayrollDeduction>>(onePage([deduction()])),
    );
    c = ProviderContainer.test(
      overrides: [
        payrollRunRepositoryProvider.overrideWithValue(runs),
        payrollDeductionRepositoryProvider.overrideWithValue(deductions),
        payrollLookupRepositoryProvider.overrideWithValue(
          MockPayrollLookupRepository(),
        ),
      ],
    );
  });

  void keepAlive(ProviderListenable<Object?> provider) {
    final sub = c.listen(provider, (_, _) {});
    addTearDown(sub.close);
  }

  /// Loads the screens that show a run, then forgets those calls so a later
  /// call proves the write invalidated them.
  Future<void> loadRunScreens() async {
    keepAlive(payrollRunsControllerProvider(runsQuery));
    keepAlive(payrollRunDetailControllerProvider(runId));
    await c.read(payrollRunsControllerProvider(runsQuery).future);
    await c.read(payrollRunDetailControllerProvider(runId).future);
    clearInteractions(runs);
  }

  Future<void> settleRunScreens() async {
    await c.read(payrollRunsControllerProvider(runsQuery).future);
    await c.read(payrollRunDetailControllerProvider(runId).future);
  }

  PayrollRunActionsController runActions() {
    keepAlive(payrollRunActionsControllerProvider);
    return c.read(payrollRunActionsControllerProvider.notifier);
  }

  group('PayrollRunActionsController', () {
    test('starts idle', () {
      keepAlive(payrollRunActionsControllerProvider);

      expect(
        c.read(payrollRunActionsControllerProvider),
        const AsyncData<PayrollActionResult?>(null),
      );
    });

    test('generate reports the new run and refreshes the run list', () async {
      when(
        () => runs.generate(any()),
      ).thenAnswer((_) async => Right<Failure, PayrollRunDetail>(detail));
      await loadRunScreens();
      final params = GeneratePayrollParams(
        weekStart: DateTime.utc(2023, 2, 8),
        idempotencyKey: testKey,
      );

      await runActions().generate(params);
      await settleRunScreens();

      expect(
        c.read(payrollRunActionsControllerProvider).value,
        PayrollActionResult(PayrollActionKind.generated, runId: runId),
      );
      verify(() => runs.generate(params)).called(1);
      verify(() => runs.listRuns(any())).called(1);
      verify(() => runs.getRun(runId)).called(1);
    });

    for (final (status, kind) in [
      ('Approved', PayrollActionKind.generateFoundApproved),
      ('Paid', PayrollActionKind.generateFoundPaid),
    ]) {
      test(
        'generate on a $status week reports nothing was generated',
        () async {
          final existing = runDetail(status: status);
          when(
            () => runs.generate(any()),
          ).thenAnswer((_) async => Right<Failure, PayrollRunDetail>(existing));

          await runActions().generate(
            GeneratePayrollParams(
              weekStart: DateTime.utc(2023, 2, 8),
              idempotencyKey: testKey,
            ),
          );

          expect(
            c.read(payrollRunActionsControllerProvider).value,
            PayrollActionResult(kind, runId: existing.run.id),
          );
        },
      );
    }

    test('is loading while the server answers', () async {
      final answer = Completer<Either<Failure, PayrollRunDetail>>();
      when(() => runs.approve(any())).thenAnswer((_) => answer.future);
      final actions = runActions();

      final pending = actions.approve(
        ApprovePayrollRunParams(runId: runId, idempotencyKey: testKey),
      );

      expect(
        c.read(payrollRunActionsControllerProvider),
        isA<AsyncLoading<PayrollActionResult?>>(),
      );
      answer.complete(Right<Failure, PayrollRunDetail>(detail));
      await pending;
      expect(
        c.read(payrollRunActionsControllerProvider).value?.kind,
        PayrollActionKind.approved,
      );
    });

    test('ignores a second write while one is in flight', () async {
      final answer = Completer<Either<Failure, PayrollRunDetail>>();
      when(() => runs.approve(any())).thenAnswer((_) => answer.future);
      final actions = runActions();
      final params = ApprovePayrollRunParams(
        runId: runId,
        idempotencyKey: testKey,
      );

      final first = actions.approve(params);
      await actions.approve(params);
      answer.complete(Right<Failure, PayrollRunDetail>(detail));
      await first;

      verify(() => runs.approve(params)).called(1);
    });

    test('approve refreshes the run list and the run', () async {
      when(
        () => runs.approve(any()),
      ).thenAnswer((_) async => Right<Failure, PayrollRunDetail>(detail));
      await loadRunScreens();

      await runActions().approve(
        ApprovePayrollRunParams(runId: runId, idempotencyKey: testKey),
      );
      await settleRunScreens();

      verify(() => runs.listRuns(any())).called(1);
      verify(() => runs.getRun(runId)).called(1);
    });

    test('mark paid reports the run of the paid payment', () async {
      final paid = payment.copyWith(status: PayrollPaymentStatus.paid);
      when(
        () => runs.markPaid(any()),
      ).thenAnswer((_) async => Right<Failure, PayrollPayment>(paid));
      await loadRunScreens();

      await runActions().markPaid(
        MarkPayrollPaymentPaidParams(
          paymentId: payment.id,
          mode: PayrollPaymentMode.upi,
          idempotencyKey: testKey,
        ),
        runId: runId,
      );
      await settleRunScreens();

      expect(
        c.read(payrollRunActionsControllerProvider).value,
        PayrollActionResult(PayrollActionKind.markedPaid, runId: runId),
      );
      verify(() => runs.getRun(runId)).called(1);
    });

    test('mark paid bumps the ledger revision other modules watch', () async {
      when(() => runs.markPaid(any())).thenAnswer(
        (_) async => Right<Failure, PayrollPayment>(
          payment.copyWith(status: PayrollPaymentStatus.paid),
        ),
      );
      keepAlive(ledgerRevisionProvider);
      final before = c.read(ledgerRevisionProvider);

      await runActions().markPaid(
        MarkPayrollPaymentPaidParams(
          paymentId: payment.id,
          mode: PayrollPaymentMode.upi,
          idempotencyKey: testKey,
        ),
        runId: runId,
      );

      expect(c.read(ledgerRevisionProvider), before + 1);
    });

    test(
      'an invalid state keeps the failure and refreshes the stale run',
      () async {
        when(() => runs.markPaid(any())).thenAnswer(
          (_) async => const Left<Failure, PayrollPayment>(_invalid),
        );
        await loadRunScreens();

        await runActions().markPaid(
          MarkPayrollPaymentPaidParams(
            paymentId: payment.id,
            mode: PayrollPaymentMode.cash,
            idempotencyKey: testKey,
          ),
          runId: runId,
        );
        await settleRunScreens();

        expect(c.read(payrollRunActionsControllerProvider).error, _invalid);
        verify(() => runs.getRun(runId)).called(1);
        verify(() => runs.listRuns(any())).called(1);
      },
    );

    test(
      'a validation failure keeps the failure and refreshes nothing',
      () async {
        when(() => runs.cancelPayment(any())).thenAnswer(
          (_) async => const Left<Failure, PayrollPayment>(_validation),
        );
        await loadRunScreens();

        await runActions().cancelPayment(
          CancelPayrollPaymentParams(paymentId: payment.id, reason: ''),
          runId: runId,
        );

        expect(c.read(payrollRunActionsControllerProvider).error, _validation);
        expect(c.read(ledgerRevisionProvider), 0);
        verifyNever(() => runs.getRun(any()));
        verifyNever(() => runs.listRuns(any()));
      },
    );

    test('cancel payment reports a confirmed cancellation', () async {
      final cancelled = payment.copyWith(
        status: PayrollPaymentStatus.cancelled,
      );
      when(
        () => runs.cancelPayment(any()),
      ).thenAnswer((_) async => Right<Failure, PayrollPayment>(cancelled));

      await runActions().cancelPayment(
        CancelPayrollPaymentParams(paymentId: payment.id, reason: 'Left site'),
        runId: runId,
      );

      expect(
        c.read(payrollRunActionsControllerProvider).value?.kind,
        PayrollActionKind.paymentCancelled,
      );
    });

    test('reset clears a failure', () async {
      when(() => runs.cancelPayment(any())).thenAnswer(
        (_) async => const Left<Failure, PayrollPayment>(_validation),
      );
      final actions = runActions();
      await actions.cancelPayment(
        CancelPayrollPaymentParams(paymentId: payment.id, reason: ''),
        runId: runId,
      );

      actions.reset();

      expect(
        c.read(payrollRunActionsControllerProvider),
        const AsyncData<PayrollActionResult?>(null),
      );
    });
  });

  group('PayrollDeductionActionsController', () {
    final input = PayrollDeductionInput(
      employeeId: 'e1',
      deductionDate: DateTime.utc(2023, 2, 7),
      amount: Decimal.parse('150'),
      reason: 'Damaged tool',
      isApproved: true,
    );

    Future<void> loadDeductions() async {
      keepAlive(payrollDeductionsControllerProvider(1));
      await c.read(payrollDeductionsControllerProvider(1).future);
      clearInteractions(deductions);
    }

    PayrollDeductionActionsController actions() {
      keepAlive(payrollDeductionActionsControllerProvider);
      return c.read(payrollDeductionActionsControllerProvider.notifier);
    }

    test('create reports success and refreshes the list', () async {
      when(() => deductions.createDeduction(any())).thenAnswer(
        (_) async => Right<Failure, PayrollDeduction>(deduction()),
      );
      await loadDeductions();

      await actions().create(input);
      await c.read(payrollDeductionsControllerProvider(1).future);

      expect(
        c.read(payrollDeductionActionsControllerProvider).value?.kind,
        PayrollActionKind.deductionCreated,
      );
      verify(() => deductions.createDeduction(input)).called(1);
      verify(() => deductions.listDeductions(any())).called(1);
    });

    test('update reports success', () async {
      when(() => deductions.updateDeduction(any())).thenAnswer(
        (_) async => Right<Failure, PayrollDeduction>(deduction()),
      );
      final params = UpdatePayrollDeductionParams(
        deductionId: 'd1',
        input: input,
      );

      await actions().update(params);

      expect(
        c.read(payrollDeductionActionsControllerProvider).value?.kind,
        PayrollActionKind.deductionUpdated,
      );
      verify(() => deductions.updateDeduction(params)).called(1);
    });

    test('delete reports success', () async {
      when(
        () => deductions.deleteDeduction(any()),
      ).thenAnswer((_) async => const Right<Failure, Unit>(unit));

      await actions().delete('d1');

      expect(
        c.read(payrollDeductionActionsControllerProvider).value?.kind,
        PayrollActionKind.deductionDeleted,
      );
    });

    test(
      'an applied deduction keeps the failure and refreshes the list',
      () async {
        const applied = Failure.invalidState(
          message: 'This deduction is already part of a payroll payment.',
        );
        when(
          () => deductions.deleteDeduction(any()),
        ).thenAnswer((_) async => const Left<Failure, Unit>(applied));
        await loadDeductions();

        await actions().delete('d1');
        await c.read(payrollDeductionsControllerProvider(1).future);

        expect(
          c.read(payrollDeductionActionsControllerProvider).error,
          applied,
        );
        verify(() => deductions.listDeductions(any())).called(1);
      },
    );

    test('a validation failure is reported without a refresh', () async {
      when(() => deductions.createDeduction(any())).thenAnswer(
        (_) async => const Left<Failure, PayrollDeduction>(_validation),
      );
      await loadDeductions();

      await actions().create(input);

      expect(
        c.read(payrollDeductionActionsControllerProvider).error,
        _validation,
      );
      verifyNever(() => deductions.listDeductions(any()));
    });
  });
}
