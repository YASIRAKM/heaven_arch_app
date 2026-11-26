import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/advances/data/datasources/advances_remote_data_source.dart';
import 'package:heavens_architecture/features/advances/data/models/advance_models.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/mocks.dart';
import '../../fixtures/advances_fixtures.dart';

void main() {
  late MockApiClient api;
  late AdvancesRemoteDataSourceImpl source;
  final key = IdempotencyKey('intent-1');

  setUpAll(() => registerFallbackValue(const ApiRequestOptions()));

  setUp(() {
    api = MockApiClient();
    source = AdvancesRemoteDataSourceImpl(api);
  });

  void stubPost(String path, Object? body) => when(
    () => api.post<Object?>(
      path,
      data: any(named: 'data'),
      options: any(named: 'options'),
    ),
  ).thenAnswer((_) async => body);

  ApiRequestOptions? sentOptions(String path) =>
      verify(
            () => api.post<Object?>(
              path,
              data: any(named: 'data'),
              options: captureAny(named: 'options'),
            ),
          ).captured.single
          as ApiRequestOptions?;

  test('listClientAdvances reads the project advances list', () async {
    when(
      () => api.get<Object?>('projects/$projectId/advances'),
    ).thenAnswer((_) async => envelope([clientAdvanceJson()]));

    final list = await source.listClientAdvances(projectId);

    expect(list.single.toEntity(), sampleReceipt());
  });

  test('recordClientAdvance sends the body and Idempotency-Key', () async {
    stubPost('projects/$projectId/advances', envelope(clientAdvanceJson()));

    final saved = await source.recordClientAdvance(
      projectId,
      ClientAdvanceRequestModel(sampleReceiptDraft()),
      key,
    );

    expect(saved.toEntity(), sampleReceipt());
    final options = sentOptions('projects/$projectId/advances');
    expect(options?.idempotencyKey, key);
    expect(options?.resolvedHeaders['Idempotency-Key'], 'intent-1');
  });

  test('payEmployeeAdvance sends the body and Idempotency-Key', () async {
    stubPost(
      'employees/$employeeId/advances',
      envelope(employeeAdvanceJson()),
    );

    await source.payEmployeeAdvance(
      employeeId,
      EmployeeAdvanceRequestModel(sampleAdvanceDraft()),
      key,
    );

    expect(sentOptions('employees/$employeeId/advances')?.idempotencyKey, key);
  });

  test(
    'cancelEmployeeAdvance posts the trimmed reason without a key',
    () async {
      stubPost(
        'employees/$employeeId/advances/ea-1/cancel',
        envelope(employeeAdvanceJson(status: 'Cancelled')),
      );

      await source.cancelEmployeeAdvance(employeeId, 'ea-1', ' Duplicate ');

      verify(
        () => api.post<Object?>(
          'employees/$employeeId/advances/ea-1/cancel',
          data: {'reason': 'Duplicate'},
        ),
      ).called(1);
    },
  );

  test('searchEmployees lists inactive employees too (no isActive)', () async {
    when(
      () => api.get<Object?>(
        'employees',
        queryParameters: any(named: 'queryParameters'),
      ),
    ).thenAnswer((_) async => pagedEnvelope([employeeJson()]));

    final page = await source.searchEmployees(search: 'Ravi');

    expect(page.items.single.toEntity(), sampleEmployee());
    final query =
        verify(
              () => api.get<Object?>(
                'employees',
                queryParameters: captureAny(named: 'queryParameters'),
              ),
            ).captured.single
            as Map<String, dynamic>;
    expect(query, {
      'page': 1,
      'pageSize': 25,
      'search': 'Ravi',
    });
  });

  test('searchProjects pages the project list', () async {
    when(
      () => api.get<Object?>(
        'projects',
        queryParameters: any(named: 'queryParameters'),
      ),
    ).thenAnswer((_) async => pagedEnvelope([advanceProjectJson()]));

    final page = await source.searchProjects(page: 2);

    expect(page.items.single.toEntity(), sampleAdvanceProject);
  });

  test('getProjectSummary and getEmployee read single records', () async {
    when(
      () => api.get<Object?>('projects/$projectId'),
    ).thenAnswer((_) async => envelope(projectDetailJson()));
    when(
      () => api.get<Object?>('employees/$employeeId'),
    ).thenAnswer((_) async => envelope(employeeJson()));

    expect(
      (await source.getProjectSummary(projectId)).toEntity(),
      sampleSummary(),
    );
    expect((await source.getEmployee(employeeId)).toEntity(), sampleEmployee());
  });

  test('listCashAccounts reads cash-accounts', () async {
    when(
      () => api.get<Object?>('cash-accounts'),
    ).thenAnswer((_) async => envelope([cashAccountJson()]));

    expect((await source.listCashAccounts()).single.toEntity(), sampleAccount);
  });

  test('throws ServerException when data is not a list', () async {
    when(
      () => api.get<Object?>('projects/$projectId/advances'),
    ).thenAnswer((_) async => envelope({'oops': true}));

    expect(
      () => source.listClientAdvances(projectId),
      throwsA(isA<ServerException>()),
    );
  });
}
