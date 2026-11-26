import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/payroll/data/datasources/payroll_remote_data_source.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_request_models.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/mocks.dart';
import '../../fixtures/payroll_payloads.dart';
import '../../payroll_test_data.dart';

void main() {
  late MockApiClient client;
  late PayrollRemoteDataSourceImpl source;

  setUpAll(() => registerFallbackValue(const ApiRequestOptions()));

  setUp(() {
    client = MockApiClient();
    source = PayrollRemoteDataSourceImpl(client);
  });

  void stubGet(String path, Object? body) => when(
    () => client.get<Object>(
      path,
      queryParameters: any(named: 'queryParameters'),
      options: any(named: 'options'),
    ),
  ).thenAnswer((_) async => body);

  void stubPost(String path, Object? body) => when(
    () => client.post<Object>(
      path,
      data: any(named: 'data'),
      queryParameters: any(named: 'queryParameters'),
      options: any(named: 'options'),
    ),
  ).thenAnswer((_) async => body);

  test('lists runs with page, range and PascalCase status', () async {
    stubGet('payroll/weeks', pagedEnvelope([runJson()]));
    final page = await source.listRuns(
      page: const PageRequest(page: 2),
      from: DateTime.utc(2023, 2, 6),
      to: DateTime.utc(2023, 2, 12),
      status: 'Draft',
    );
    expect(page.items.single.status, 'Draft');
    final query =
        verify(
              () => client.get<Object>(
                'payroll/weeks',
                queryParameters: captureAny(named: 'queryParameters'),
                options: any(named: 'options'),
              ),
            ).captured.single
            as Map<String, dynamic>;
    expect(query, {
      'page': 2,
      'pageSize': 25,
      'from': '2023-02-06',
      'to': '2023-02-12',
      'status': 'Draft',
    });
  });

  test('reads a run by its encoded id', () async {
    stubGet('payroll/runs/r%2F1', envelope(runDetailJson()));
    final detail = await source.getRun('r/1');
    expect(detail.payments, hasLength(1));
  });

  test('generate posts the body with the idempotency key', () async {
    stubPost('payroll/weeks/generate', envelope(runDetailJson()));
    await source.generate(
      GeneratePayrollRequestModel(weekStart: DateTime.utc(2023, 2, 6)),
      idempotencyKey: testKey,
    );
    final captured = verify(
      () => client.post<Object>(
        'payroll/weeks/generate',
        data: captureAny(named: 'data'),
        queryParameters: any(named: 'queryParameters'),
        options: captureAny(named: 'options'),
      ),
    ).captured;
    expect((captured[0] as Map<String, dynamic>)['weekStart'], '2023-02-06');
    expect(
      (captured[1] as ApiRequestOptions).resolvedHeaders['Idempotency-Key'],
      'key-1',
    );
  });

  test('approve sends the idempotency key', () async {
    stubPost('payroll/runs/r1/approve', envelope(runDetailJson()));
    await source.approve('r1', idempotencyKey: testKey);
    final options =
        verify(
              () => client.post<Object>(
                'payroll/runs/r1/approve',
                data: any(named: 'data'),
                queryParameters: any(named: 'queryParameters'),
                options: captureAny(named: 'options'),
              ),
            ).captured.single
            as ApiRequestOptions;
    expect(options.idempotencyKey, testKey);
  });

  test('mark paid posts the request and reads the payment', () async {
    stubPost(
      'payroll/payments/p1/mark-paid',
      envelope(paymentJson(status: 'Paid', paymentMode: 'Upi')),
    );
    final payment = await source.markPaid(
      'p1',
      const MarkPaidRequestModel(mode: 'Upi'),
      idempotencyKey: testKey,
    );
    expect(payment.status, 'Paid');
  });

  test('cancel posts the reason without a key', () async {
    stubPost('payroll/payments/p1/cancel', envelope(paymentJson()));
    await source.cancelPayment(
      'p1',
      const CancelPaymentRequestModel(reason: 'Left'),
    );
    verify(
      () => client.post<Object>(
        'payroll/payments/p1/cancel',
        data: {'reason': 'Left'},
        queryParameters: any(named: 'queryParameters'),
        options: any(named: 'options'),
      ),
    ).called(1);
  });

  test('lists deductions for an employee', () async {
    stubGet('payroll/deductions', pagedEnvelope([deductionJson()]));
    final page = await source.listDeductions(
      page: const PageRequest(),
      employeeId: 'e1',
    );
    expect(page.items.single.reason, 'Damaged tool');
  });

  test('updates and deletes a deduction by id', () async {
    when(
      () => client.put<Object>(
        'payroll/deductions/d1',
        data: any(named: 'data'),
        queryParameters: any(named: 'queryParameters'),
        options: any(named: 'options'),
      ),
    ).thenAnswer((_) async => envelope(deductionJson()));
    when(
      () => client.delete<Object>(
        'payroll/deductions/d1',
        data: any(named: 'data'),
        queryParameters: any(named: 'queryParameters'),
        options: any(named: 'options'),
      ),
    ).thenAnswer((_) async => null);
    final request = PayrollDeductionRequestModel.fromJson(
      deductionJson()..remove('id'),
    );
    await source.updateDeduction('d1', request);
    await source.deleteDeduction('d1');
    verify(
      () => client.delete<Object>(
        'payroll/deductions/d1',
        data: any(named: 'data'),
        queryParameters: any(named: 'queryParameters'),
        options: any(named: 'options'),
      ),
    ).called(1);
  });

  test('lists active employees only', () async {
    stubGet('employees', pagedEnvelope([employeeJson()]));
    await source.listActiveEmployees(page: const PageRequest(pageSize: 200));
    final query =
        verify(
              () => client.get<Object>(
                'employees',
                queryParameters: captureAny(named: 'queryParameters'),
                options: any(named: 'options'),
              ),
            ).captured.single
            as Map<String, dynamic>;
    expect(query['isActive'], 'true');
    expect(query['pageSize'], 200);
  });

  test('reads an unpaged account list', () async {
    stubGet('cash-accounts', envelope([cashAccountJson()]));
    final accounts = await source.listCashAccounts();
    expect(accounts.single.name, 'Cash in hand');
  });

  test('throws ServerException for a malformed account list', () async {
    stubGet('cash-accounts', envelope({'not': 'a list'}));
    expect(source.listCashAccounts, throwsA(isA<ServerException>()));
  });

  test('reads the week convention from the business', () async {
    stubGet('business', envelope({'weekStartsOn': 'Monday'}));
    expect(await source.getWeekStartsOn(), 'Monday');
  });

  test('throws ServerException when the envelope is missing', () async {
    stubGet('payroll/runs/r1', {'unexpected': true});
    expect(() => source.getRun('r1'), throwsA(isA<ServerException>()));
  });
}
