import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_deduction.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_lookups.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_detail.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_list_query.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_deductions_controller.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_lookup_providers.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_providers.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_run_detail_controller.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_runs_controller.dart';
import 'package:mocktail/mocktail.dart';

import '../../payroll_test_data.dart';

const _offline = Failure.network();
const _missing = Failure.notFound(message: 'Payroll run not found');

void main() {
  late MockPayrollRunRepository runs;
  late MockPayrollDeductionRepository deductions;
  late MockPayrollLookupRepository lookups;
  late ProviderContainer c;

  setUpAll(registerPayrollFallbacks);

  setUp(() {
    runs = MockPayrollRunRepository();
    deductions = MockPayrollDeductionRepository();
    lookups = MockPayrollLookupRepository();
    c = ProviderContainer.test(
      overrides: [
        payrollRunRepositoryProvider.overrideWithValue(runs),
        payrollDeductionRepositoryProvider.overrideWithValue(deductions),
        payrollLookupRepositoryProvider.overrideWithValue(lookups),
      ],
    );
  });

  void keepAlive(ProviderListenable<Object?> provider) {
    final sub = c.listen(provider, (_, _) {});
    addTearDown(sub.close);
  }

  group('PayrollRunsController', () {
    const query = PayrollRunsQuery(filter: PayrollRunFilter.paid, page: 2);
    final provider = payrollRunsControllerProvider(query);

    test('goes from loading to the page of runs', () async {
      final page = onePage([runDetail().run]);
      when(
        () => runs.listRuns(any()),
      ).thenAnswer((_) async => Right<Failure, Paged<PayrollRun>>(page));
      keepAlive(provider);

      expect(c.read(provider), isA<AsyncLoading<Paged<PayrollRun>>>());
      expect(await c.read(provider.future), page);
    });

    test('sends the status filter and page', () async {
      when(() => runs.listRuns(any())).thenAnswer(
        (_) async => Right<Failure, Paged<PayrollRun>>(onePage(const [])),
      );
      keepAlive(provider);

      await c.read(provider.future);

      final params =
          verify(() => runs.listRuns(captureAny())).captured.single
              as ListPayrollRunsParams;
      expect(params.status, PayrollRunStatus.paid);
      expect(params.page.page, 2);
    });

    test('goes from loading to the failure', () async {
      when(
        () => runs.listRuns(any()),
      ).thenAnswer(
        (_) async => const Left<Failure, Paged<PayrollRun>>(_offline),
      );
      keepAlive(provider);

      await expectLater(c.read(provider.future), throwsA(_offline));
      expect(c.read(provider).error, _offline);
    });
  });

  group('PayrollRunDetailController', () {
    final detail = runDetail();
    final provider = payrollRunDetailControllerProvider(detail.run.id);

    test('goes from loading to the run with its lines', () async {
      when(
        () => runs.getRun(detail.run.id),
      ).thenAnswer((_) async => Right<Failure, PayrollRunDetail>(detail));
      keepAlive(provider);

      expect(c.read(provider), isA<AsyncLoading<PayrollRunDetail>>());
      expect(await c.read(provider.future), detail);
    });

    test('goes from loading to not found', () async {
      when(() => runs.getRun(any())).thenAnswer(
        (_) async => const Left<Failure, PayrollRunDetail>(_missing),
      );
      keepAlive(provider);

      await expectLater(c.read(provider.future), throwsA(_missing));
      expect(c.read(provider).error, _missing);
    });
  });

  group('PayrollDeductionsController', () {
    final provider = payrollDeductionsControllerProvider(3);

    test('goes from loading to the requested page', () async {
      final page = onePage([deduction()]);
      when(() => deductions.listDeductions(any())).thenAnswer(
        (_) async => Right<Failure, Paged<PayrollDeduction>>(page),
      );
      keepAlive(provider);

      expect(c.read(provider), isA<AsyncLoading<Paged<PayrollDeduction>>>());
      expect(await c.read(provider.future), page);
      final params =
          verify(() => deductions.listDeductions(captureAny())).captured.single
              as ListPayrollDeductionsParams;
      expect(params.page.page, 3);
    });

    test('goes from loading to the failure', () async {
      when(() => deductions.listDeductions(any())).thenAnswer(
        (_) async => const Left<Failure, Paged<PayrollDeduction>>(_offline),
      );
      keepAlive(provider);

      await expectLater(c.read(provider.future), throwsA(_offline));
    });
  });

  group('payroll lookups', () {
    test('week convention goes from loading to the day', () async {
      when(() => lookups.getWeekStartsOn()).thenAnswer(
        (_) async =>
            const Right<Failure, PayrollWeekDay>(PayrollWeekDay.monday),
      );
      keepAlive(payrollWeekConventionProvider);

      expect(
        c.read(payrollWeekConventionProvider),
        isA<AsyncLoading<PayrollWeekDay>>(),
      );
      expect(
        await c.read(payrollWeekConventionProvider.future),
        PayrollWeekDay.monday,
      );
    });

    test('week convention reports a failure', () async {
      when(() => lookups.getWeekStartsOn()).thenAnswer(
        (_) async => const Left<Failure, PayrollWeekDay>(_offline),
      );
      keepAlive(payrollWeekConventionProvider);

      await expectLater(
        c.read(payrollWeekConventionProvider.future),
        throwsA(_offline),
      );
    });

    test('employee options ask for the largest page of active staff', () async {
      const employee = PayrollEmployeeOption(id: 'e1', fullName: 'Imran Khan');
      when(() => lookups.listActiveEmployees(any())).thenAnswer(
        (_) async => Right<Failure, Paged<PayrollEmployeeOption>>(
          onePage(const [employee]),
        ),
      );
      keepAlive(payrollEmployeeOptionsProvider);

      expect(await c.read(payrollEmployeeOptionsProvider.future), [employee]);
      final page =
          verify(
                () => lookups.listActiveEmployees(captureAny()),
              ).captured.single
              as PageRequest;
      expect(page.pageSize, PageRequest.maxPageSize);
    });

    test('employee options report a failure', () async {
      when(() => lookups.listActiveEmployees(any())).thenAnswer(
        (_) async =>
            const Left<Failure, Paged<PayrollEmployeeOption>>(_offline),
      );
      keepAlive(payrollEmployeeOptionsProvider);

      await expectLater(
        c.read(payrollEmployeeOptionsProvider.future),
        throwsA(_offline),
      );
    });

    test('cash accounts go from loading to the accounts', () async {
      const account = PayrollCashAccount(
        id: 'a1',
        name: 'Cash in hand',
        isDefault: true,
        isActive: true,
      );
      when(() => lookups.listCashAccounts()).thenAnswer(
        (_) async => const Right<Failure, List<PayrollCashAccount>>([account]),
      );
      keepAlive(payrollCashAccountsProvider);

      expect(
        c.read(payrollCashAccountsProvider),
        isA<AsyncLoading<List<PayrollCashAccount>>>(),
      );
      expect(await c.read(payrollCashAccountsProvider.future), [account]);
    });

    test('cash accounts report a failure', () async {
      when(() => lookups.listCashAccounts()).thenAnswer(
        (_) async => const Left<Failure, List<PayrollCashAccount>>(_offline),
      );
      keepAlive(payrollCashAccountsProvider);

      await expectLater(
        c.read(payrollCashAccountsProvider.future),
        throwsA(_offline),
      );
    });
  });
}
