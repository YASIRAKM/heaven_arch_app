import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_lookups.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/approve_payroll_run.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/cancel_payroll_payment.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/create_payroll_deduction.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/delete_payroll_deduction.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/generate_payroll_run.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/get_payroll_run.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/get_payroll_week_convention.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/list_payroll_cash_accounts.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/list_payroll_deductions.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/list_payroll_employee_options.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/list_payroll_runs.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/mark_payroll_payment_paid.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/update_payroll_deduction.dart';
import 'package:mocktail/mocktail.dart';

import '../../payroll_test_data.dart';

const _failure = Failure.notFound(message: 'Payroll run not found');

void main() {
  late MockPayrollRunRepository runs;
  late MockPayrollDeductionRepository deductions;
  late MockPayrollLookupRepository lookups;

  setUpAll(registerPayrollFallbacks);

  setUp(() {
    runs = MockPayrollRunRepository();
    deductions = MockPayrollDeductionRepository();
    lookups = MockPayrollLookupRepository();
  });

  final detail = runDetail();
  final payment = detail.payments.first;
  final generate = GeneratePayrollParams(
    weekStart: DateTime.utc(2023, 2, 6),
    idempotencyKey: testKey,
  );
  final approve = ApprovePayrollRunParams(
    runId: detail.run.id,
    idempotencyKey: testKey,
  );
  final markPaid = MarkPayrollPaymentPaidParams(
    paymentId: payment.id,
    mode: PayrollPaymentMode.upi,
    idempotencyKey: testKey,
  );
  const cancel = CancelPayrollPaymentParams(paymentId: 'p1', reason: 'Left');
  final input = PayrollDeductionInput(
    employeeId: 'e1',
    deductionDate: DateTime.utc(2023, 2, 7),
    amount: Decimal.parse('150'),
    reason: 'Damaged tool',
    isApproved: true,
  );
  final d = deduction();

  group('ListPayrollRuns', () {
    test('returns the repository page', () async {
      final page = onePage([detail.run]);
      when(() => runs.listRuns(any())).thenAnswer((_) async => Right(page));
      final result = await ListPayrollRuns(runs)(const ListPayrollRunsParams());
      expect(result, Right<Failure, Paged<dynamic>>(page));
      verify(() => runs.listRuns(const ListPayrollRunsParams())).called(1);
    });

    test('returns the repository failure unchanged', () async {
      when(
        () => runs.listRuns(any()),
      ).thenAnswer((_) async => const Left(_failure));
      final result = await ListPayrollRuns(runs)(const ListPayrollRunsParams());
      expect(result, const Left<Failure, dynamic>(_failure));
    });
  });

  group('GetPayrollRun', () {
    test('returns the run detail', () async {
      when(() => runs.getRun('r1')).thenAnswer((_) async => Right(detail));
      expect(await GetPayrollRun(runs)('r1'), Right<Failure, dynamic>(detail));
    });

    test('returns the failure unchanged', () async {
      when(
        () => runs.getRun('r1'),
      ).thenAnswer((_) async => const Left(_failure));
      expect(
        await GetPayrollRun(runs)('r1'),
        const Left<Failure, dynamic>(_failure),
      );
    });
  });

  group('GeneratePayrollRun', () {
    test('passes params with the idempotency key', () async {
      when(() => runs.generate(any())).thenAnswer((_) async => Right(detail));
      expect(
        await GeneratePayrollRun(runs)(generate),
        Right<Failure, dynamic>(detail),
      );
      verify(() => runs.generate(generate)).called(1);
    });

    test('returns the failure unchanged', () async {
      when(
        () => runs.generate(any()),
      ).thenAnswer((_) async => const Left(_failure));
      expect(
        await GeneratePayrollRun(runs)(generate),
        const Left<Failure, dynamic>(_failure),
      );
    });
  });

  group('ApprovePayrollRun', () {
    test('delegates to the repository', () async {
      when(() => runs.approve(any())).thenAnswer((_) async => Right(detail));
      expect(
        await ApprovePayrollRun(runs)(approve),
        Right<Failure, dynamic>(detail),
      );
      verify(() => runs.approve(approve)).called(1);
    });

    test('returns the failure unchanged', () async {
      const failure = Failure.businessRule(
        message: 'The run has no pending payments to approve.',
      );
      when(
        () => runs.approve(any()),
      ).thenAnswer((_) async => const Left(failure));
      expect(
        await ApprovePayrollRun(runs)(approve),
        const Left<Failure, dynamic>(failure),
      );
    });
  });

  group('MarkPayrollPaymentPaid', () {
    test('delegates to the repository', () async {
      when(() => runs.markPaid(any())).thenAnswer((_) async => Right(payment));
      expect(
        await MarkPayrollPaymentPaid(runs)(markPaid),
        Right<Failure, dynamic>(payment),
      );
      verify(() => runs.markPaid(markPaid)).called(1);
    });

    test('returns the failure unchanged', () async {
      const failure = Failure.invalidState(
        message: 'Approve the payroll run before marking payments paid.',
      );
      when(
        () => runs.markPaid(any()),
      ).thenAnswer((_) async => const Left(failure));
      expect(
        await MarkPayrollPaymentPaid(runs)(markPaid),
        const Left<Failure, dynamic>(failure),
      );
    });
  });

  group('CancelPayrollPayment', () {
    test('delegates to the repository', () async {
      when(
        () => runs.cancelPayment(any()),
      ).thenAnswer((_) async => Right(payment));
      expect(
        await CancelPayrollPayment(runs)(cancel),
        Right<Failure, dynamic>(payment),
      );
      verify(() => runs.cancelPayment(cancel)).called(1);
    });

    test('returns the failure unchanged', () async {
      when(
        () => runs.cancelPayment(any()),
      ).thenAnswer((_) async => const Left(_failure));
      expect(
        await CancelPayrollPayment(runs)(cancel),
        const Left<Failure, dynamic>(_failure),
      );
    });
  });

  group('ListPayrollDeductions', () {
    test('returns the page', () async {
      final page = onePage([d]);
      when(
        () => deductions.listDeductions(any()),
      ).thenAnswer((_) async => Right(page));
      expect(
        await ListPayrollDeductions(deductions)(
          const ListPayrollDeductionsParams(),
        ),
        Right<Failure, dynamic>(page),
      );
    });

    test('returns the failure unchanged', () async {
      when(
        () => deductions.listDeductions(any()),
      ).thenAnswer((_) async => const Left(_failure));
      expect(
        await ListPayrollDeductions(deductions)(
          const ListPayrollDeductionsParams(),
        ),
        const Left<Failure, dynamic>(_failure),
      );
    });
  });

  group('CreatePayrollDeduction', () {
    test('delegates to the repository', () async {
      when(
        () => deductions.createDeduction(any()),
      ).thenAnswer((_) async => Right(d));
      expect(
        await CreatePayrollDeduction(deductions)(input),
        Right<Failure, dynamic>(d),
      );
      verify(() => deductions.createDeduction(input)).called(1);
    });

    test('returns the failure unchanged', () async {
      when(
        () => deductions.createDeduction(any()),
      ).thenAnswer((_) async => const Left(_failure));
      expect(
        await CreatePayrollDeduction(deductions)(input),
        const Left<Failure, dynamic>(_failure),
      );
    });
  });

  group('UpdatePayrollDeduction', () {
    final params = UpdatePayrollDeductionParams(
      deductionId: 'd1',
      input: input,
    );

    test('delegates to the repository', () async {
      when(
        () => deductions.updateDeduction(any()),
      ).thenAnswer((_) async => Right(d));
      expect(
        await UpdatePayrollDeduction(deductions)(params),
        Right<Failure, dynamic>(d),
      );
      verify(() => deductions.updateDeduction(params)).called(1);
    });

    test('returns the failure unchanged', () async {
      const failure = Failure.invalidState(
        message: 'This deduction is already part of a payroll payment.',
      );
      when(
        () => deductions.updateDeduction(any()),
      ).thenAnswer((_) async => const Left(failure));
      expect(
        await UpdatePayrollDeduction(deductions)(params),
        const Left<Failure, dynamic>(failure),
      );
    });
  });

  group('DeletePayrollDeduction', () {
    test('delegates to the repository', () async {
      when(
        () => deductions.deleteDeduction('d1'),
      ).thenAnswer((_) async => const Right(unit));
      expect(
        await DeletePayrollDeduction(deductions)('d1'),
        const Right<Failure, Unit>(unit),
      );
    });

    test('returns the failure unchanged', () async {
      when(
        () => deductions.deleteDeduction('d1'),
      ).thenAnswer((_) async => const Left(_failure));
      expect(
        await DeletePayrollDeduction(deductions)('d1'),
        const Left<Failure, Unit>(_failure),
      );
    });
  });

  group('ListPayrollEmployeeOptions', () {
    const request = PageRequest(pageSize: 200);
    final page = onePage([
      const PayrollEmployeeOption(id: 'e1', fullName: 'Imran Khan'),
    ]);

    test('returns the page', () async {
      when(
        () => lookups.listActiveEmployees(request),
      ).thenAnswer((_) async => Right(page));
      expect(
        await ListPayrollEmployeeOptions(lookups)(request),
        Right<Failure, dynamic>(page),
      );
    });

    test('returns the failure unchanged', () async {
      when(
        () => lookups.listActiveEmployees(request),
      ).thenAnswer((_) async => const Left(_failure));
      expect(
        await ListPayrollEmployeeOptions(lookups)(request),
        const Left<Failure, dynamic>(_failure),
      );
    });
  });

  group('ListPayrollCashAccounts', () {
    const accounts = [
      PayrollCashAccount(
        id: 'a1',
        name: 'Cash in hand',
        isDefault: true,
        isActive: true,
      ),
    ];

    test('returns the accounts', () async {
      when(
        () => lookups.listCashAccounts(),
      ).thenAnswer((_) async => const Right(accounts));
      expect(
        await ListPayrollCashAccounts(lookups)(const NoParams()),
        const Right<Failure, List<PayrollCashAccount>>(accounts),
      );
    });

    test('returns the failure unchanged', () async {
      when(
        () => lookups.listCashAccounts(),
      ).thenAnswer((_) async => const Left(_failure));
      expect(
        await ListPayrollCashAccounts(lookups)(const NoParams()),
        const Left<Failure, List<PayrollCashAccount>>(_failure),
      );
    });
  });

  group('GetPayrollWeekConvention', () {
    test('returns the configured day', () async {
      when(
        () => lookups.getWeekStartsOn(),
      ).thenAnswer((_) async => const Right(PayrollWeekDay.monday));
      expect(
        await GetPayrollWeekConvention(lookups)(const NoParams()),
        const Right<Failure, PayrollWeekDay>(PayrollWeekDay.monday),
      );
    });

    test('returns the failure unchanged', () async {
      when(
        () => lookups.getWeekStartsOn(),
      ).thenAnswer((_) async => const Left(_failure));
      expect(
        await GetPayrollWeekConvention(lookups)(const NoParams()),
        const Left<Failure, PayrollWeekDay>(_failure),
      );
    });
  });
}
