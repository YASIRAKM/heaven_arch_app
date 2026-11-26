import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_deduction_model.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_lookup_models.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_payment_model.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_request_models.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_run_detail_model.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_run_model.dart';
import 'package:heavens_architecture/features/payroll/data/repositories/payroll_deduction_repository_impl.dart';
import 'package:heavens_architecture/features/payroll/data/repositories/payroll_lookup_repository_impl.dart';
import 'package:heavens_architecture/features/payroll/data/repositories/payroll_run_repository_impl.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/payroll_payloads.dart';
import '../../payroll_test_data.dart';

ServerException _server(String code, int status) =>
    ServerException('Server said no', statusCode: status, code: code);

Failure _left<T>(Either<Failure, T> result) =>
    result.fold((failure) => failure, (_) => throw StateError('Right'));

T _right<T>(Either<Failure, T> result) =>
    result.fold((failure) => throw StateError('$failure'), (value) => value);

void main() {
  late MockPayrollRemoteDataSource remote;

  setUpAll(() {
    registerPayrollFallbacks();
    registerFallbackValue(
      GeneratePayrollRequestModel(weekStart: DateTime.utc(2023, 2, 6)),
    );
    registerFallbackValue(const MarkPaidRequestModel(mode: 'Cash'));
    registerFallbackValue(const CancelPaymentRequestModel(reason: 'r'));
    registerFallbackValue(
      PayrollDeductionRequestModel(
        employeeId: 'e',
        deductionDate: DateTime.utc(2023, 2, 7),
        amount: Decimal.one,
        reason: 'r',
        isApproved: true,
      ),
    );
  });

  setUp(() => remote = MockPayrollRemoteDataSource());

  group('PayrollRunRepositoryImpl', () {
    late PayrollRunRepositoryImpl repository;
    setUp(() => repository = PayrollRunRepositoryImpl(remote));

    test('lists runs as entities and sends the status wire value', () async {
      when(
        () => remote.listRuns(
          page: any(named: 'page'),
          from: any(named: 'from'),
          to: any(named: 'to'),
          status: any(named: 'status'),
        ),
      ).thenAnswer(
        (_) async => onePage([PayrollRunModel.fromJson(runJson())]),
      );
      final result = await repository.listRuns(
        const ListPayrollRunsParams(status: PayrollRunStatus.paid),
      );
      expect(_right(result).items.single.status, PayrollRunStatus.draft);
      verify(
        () => remote.listRuns(
          page: const PageRequest(),
          status: 'Paid',
        ),
      ).called(1);
    });

    test('maps NOT_FOUND on a run to NotFoundFailure', () async {
      when(
        () => remote.getRun('r1'),
      ).thenThrow(_server(ApiErrorCodes.notFound, 404));
      expect(_left(await repository.getRun('r1')), isA<NotFoundFailure>());
    });

    test('generate passes the key and returns the detail', () async {
      when(
        () => remote.generate(
          any(),
          idempotencyKey: any(named: 'idempotencyKey'),
        ),
      ).thenAnswer(
        (_) async => PayrollRunDetailModel.fromJson(runDetailJson()),
      );
      final result = await repository.generate(
        GeneratePayrollParams(
          weekStart: DateTime.utc(2023, 2, 6),
          idempotencyKey: testKey,
        ),
      );
      expect(_right(result).payments, hasLength(1));
      verify(
        () => remote.generate(any(), idempotencyKey: testKey),
      ).called(1);
    });

    test('maps IDEMPOTENCY_CONFLICT on generate to ConflictFailure', () async {
      when(
        () => remote.generate(
          any(),
          idempotencyKey: any(named: 'idempotencyKey'),
        ),
      ).thenThrow(_server(ApiErrorCodes.idempotencyConflict, 409));
      final failure = _left(
        await repository.generate(
          GeneratePayrollParams(
            weekStart: DateTime.utc(2023, 2, 6),
            idempotencyKey: testKey,
          ),
        ),
      );
      expect(
        failure,
        isA<ConflictFailure>().having(
          (f) => f.code,
          'code',
          ApiErrorCodes.idempotencyConflict,
        ),
      );
    });

    test('maps BUSINESS_RULE_VIOLATION on approve', () async {
      when(
        () => remote.approve(
          'r1',
          idempotencyKey: any(named: 'idempotencyKey'),
        ),
      ).thenThrow(_server(ApiErrorCodes.businessRule, 400));
      final failure = _left(
        await repository.approve(
          ApprovePayrollRunParams(runId: 'r1', idempotencyKey: testKey),
        ),
      );
      expect(failure, isA<BusinessRuleFailure>());
    });

    test('mark paid sends the PascalCase mode', () async {
      when(
        () => remote.markPaid(
          'p1',
          any(),
          idempotencyKey: any(named: 'idempotencyKey'),
        ),
      ).thenAnswer(
        (_) async => PayrollPaymentModel.fromJson(
          paymentJson(status: 'Paid', paymentMode: 'Bank'),
        ),
      );
      final result = await repository.markPaid(
        MarkPayrollPaymentPaidParams(
          paymentId: 'p1',
          mode: PayrollPaymentMode.bank,
          idempotencyKey: testKey,
        ),
      );
      expect(_right(result).paymentMode, PayrollPaymentMode.bank);
      verify(
        () => remote.markPaid(
          'p1',
          const MarkPaidRequestModel(mode: 'Bank'),
          idempotencyKey: testKey,
        ),
      ).called(1);
    });

    test('maps INVALID_STATE on mark paid to InvalidStateFailure', () async {
      when(
        () => remote.markPaid(
          'p1',
          any(),
          idempotencyKey: any(named: 'idempotencyKey'),
        ),
      ).thenThrow(_server(ApiErrorCodes.invalidState, 409));
      final failure = _left(
        await repository.markPaid(
          MarkPayrollPaymentPaidParams(
            paymentId: 'p1',
            mode: PayrollPaymentMode.cash,
            idempotencyKey: testKey,
          ),
        ),
      );
      expect(failure, isA<InvalidStateFailure>());
    });

    test('maps a network error on cancel to NetworkFailure', () async {
      when(
        () => remote.cancelPayment('p1', any()),
      ).thenThrow(const NetworkException('offline'));
      final failure = _left(
        await repository.cancelPayment(
          const CancelPayrollPaymentParams(paymentId: 'p1', reason: 'Left'),
        ),
      );
      expect(failure, isA<NetworkFailure>());
    });

    test('cancel returns the cancelled payment', () async {
      when(() => remote.cancelPayment('p1', any())).thenAnswer(
        (_) async =>
            PayrollPaymentModel.fromJson(paymentJson(status: 'Cancelled')),
      );
      final result = await repository.cancelPayment(
        const CancelPayrollPaymentParams(paymentId: 'p1', reason: 'Left'),
      );
      expect(_right(result).status, PayrollPaymentStatus.cancelled);
    });
  });

  group('PayrollDeductionRepositoryImpl', () {
    late PayrollDeductionRepositoryImpl repository;
    setUp(() => repository = PayrollDeductionRepositoryImpl(remote));
    final input = PayrollDeductionInput(
      employeeId: 'e1',
      deductionDate: DateTime.utc(2023, 2, 7),
      amount: Decimal.parse('150'),
      reason: 'Damaged tool',
      isApproved: true,
    );

    test('lists deductions as entities', () async {
      when(
        () => remote.listDeductions(
          page: any(named: 'page'),
          employeeId: any(named: 'employeeId'),
          from: any(named: 'from'),
          to: any(named: 'to'),
        ),
      ).thenAnswer(
        (_) async => onePage([PayrollDeductionModel.fromJson(deductionJson())]),
      );
      final result = await repository.listDeductions(
        const ListPayrollDeductionsParams(),
      );
      expect(_right(result).items.single.amount, Decimal.parse('150'));
    });

    test('create returns the created deduction', () async {
      when(() => remote.createDeduction(any())).thenAnswer(
        (_) async => PayrollDeductionModel.fromJson(deductionJson()),
      );
      expect(
        _right(await repository.createDeduction(input)).reason,
        'Damaged tool',
      );
    });

    test('maps VALIDATION_ERROR fields on create', () async {
      when(() => remote.createDeduction(any())).thenThrow(
        const ServerException(
          'One or more fields are invalid.',
          statusCode: 400,
          code: ApiErrorCodes.validation,
          fields: {
            'amount': ["'Amount' must be greater than '0'."],
          },
        ),
      );
      final failure = _left(await repository.createDeduction(input));
      expect(
        failure,
        isA<ValidationFailure>().having(
          (f) => f.fields.keys,
          'fields',
          contains('amount'),
        ),
      );
    });

    test('maps INVALID_STATE on update of an applied deduction', () async {
      when(
        () => remote.updateDeduction('d1', any()),
      ).thenThrow(_server(ApiErrorCodes.invalidState, 409));
      final failure = _left(
        await repository.updateDeduction(
          UpdatePayrollDeductionParams(deductionId: 'd1', input: input),
        ),
      );
      expect(failure, isA<InvalidStateFailure>());
    });

    test('delete returns unit', () async {
      when(() => remote.deleteDeduction('d1')).thenAnswer((_) async {});
      expect(
        await repository.deleteDeduction('d1'),
        const Right<Failure, Unit>(unit),
      );
    });

    test('maps NOT_FOUND on delete', () async {
      when(
        () => remote.deleteDeduction('d1'),
      ).thenThrow(_server(ApiErrorCodes.notFound, 404));
      expect(
        _left(await repository.deleteDeduction('d1')),
        isA<NotFoundFailure>(),
      );
    });
  });

  group('PayrollLookupRepositoryImpl', () {
    late PayrollLookupRepositoryImpl repository;
    setUp(() => repository = PayrollLookupRepositoryImpl(remote));

    test('lists active employees', () async {
      when(
        () => remote.listActiveEmployees(page: any(named: 'page')),
      ).thenAnswer(
        (_) async =>
            onePage([PayrollEmployeeOptionModel.fromJson(employeeJson())]),
      );
      final result = await repository.listActiveEmployees(const PageRequest());
      expect(_right(result).items.single.fullName, 'Imran Khan');
    });

    test('lists cash accounts', () async {
      when(() => remote.listCashAccounts()).thenAnswer(
        (_) async => [PayrollCashAccountModel.fromJson(cashAccountJson())],
      );
      expect(_right(await repository.listCashAccounts()), hasLength(1));
    });

    test('maps FORBIDDEN on cash accounts', () async {
      when(
        () => remote.listCashAccounts(),
      ).thenThrow(_server(ApiErrorCodes.forbidden, 403));
      expect(
        _left(await repository.listCashAccounts()),
        isA<ForbiddenFailure>(),
      );
    });

    test('maps the week convention, unknown when unrecognised', () async {
      when(() => remote.getWeekStartsOn()).thenAnswer((_) async => 'Monday');
      expect(_right(await repository.getWeekStartsOn()), PayrollWeekDay.monday);
      when(() => remote.getWeekStartsOn()).thenAnswer((_) async => 'Funday');
      expect(
        _right(await repository.getWeekStartsOn()),
        PayrollWeekDay.unknown,
      );
    });
  });
}
