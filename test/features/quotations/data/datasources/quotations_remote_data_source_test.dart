import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/quotations/data/datasources/quotations_remote_data_source.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_request_model.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/mocks.dart';
import '../../fixtures/quotation_fixtures.dart';

void main() {
  late MockApiClient api;
  late QuotationsRemoteDataSourceImpl source;

  setUpAll(() => registerFallbackValue(const ApiRequestOptions()));

  setUp(() {
    api = MockApiClient();
    source = QuotationsRemoteDataSourceImpl(api);
  });

  Map<String, dynamic> envelope(Object? data) => {
    'data': data,
    'meta': <String, dynamic>{},
  };

  test('lists a project quotations from the unpaged envelope', () async {
    when(
      () => api.get<Object?>('projects/$projectId/quotations'),
    ).thenAnswer((_) async => envelope([summaryJson()]));

    final rows = await source.getProjectQuotations(projectId);

    expect(rows.single.id, quotationId);
  });

  test('throws ServerException for a malformed list body', () async {
    when(
      () => api.get<Object?>('projects/$projectId/quotations'),
    ).thenAnswer((_) async => envelope({'not': 'a list'}));

    expect(
      () => source.getProjectQuotations(projectId),
      throwsA(isA<ServerException>()),
    );
  });

  test('reads one quotation', () async {
    when(
      () => api.get<Object?>('quotations/$quotationId'),
    ).thenAnswer((_) async => envelope(quotationJson()));

    final q = await source.getQuotation(quotationId);

    expect(q.quotationNumber, 'QT-2026-0008');
  });

  test('reads templates', () async {
    when(
      () => api.get<Object?>('quotation-templates'),
    ).thenAnswer((_) async => envelope([templateJson()]));

    final templates = await source.getTemplates();

    expect(templates.single.id, 'default-residential');
  });

  test('searches projects with paging and search', () async {
    when(
      () => api.get<Object?>(
        'projects',
        queryParameters: {'page': 1, 'pageSize': 200, 'search': 'villa'},
      ),
    ).thenAnswer(
      (_) async => {
        'data': [projectJson()],
        'meta': {'page': 1, 'pageSize': 200, 'totalCount': 1, 'totalPages': 1},
      },
    );

    final page = await source.searchProjects(
      const PageRequest(pageSize: 200, search: 'villa'),
    );

    expect(page.items.single.clientName, 'Mr. Rahul Sharma');
    expect(page.totalCount, 1);
  });

  test('reads one project from the project detail payload', () async {
    when(() => api.get<Object?>('projects/$projectId')).thenAnswer(
      (_) async => envelope({
        'project': {...projectJson(), 'status': 'Closed'},
        'balance': {'balance': 0},
      }),
    );

    final model = await source.getProject(projectId);

    expect(model.id, projectId);
    expect(model.status, 'Closed');
  });

  test('a project detail without a project object is malformed', () async {
    when(
      () => api.get<Object?>('projects/$projectId'),
    ).thenAnswer((_) async => envelope(<String, dynamic>{}));

    expect(
      () => source.getProject(projectId),
      throwsA(isA<ServerException>()),
    );
  });

  test('creates under the project with the request body', () async {
    final request = QuotationRequestModel.fromDraft(draft());
    when(
      () => api.post<Object?>(
        'projects/$projectId/quotations',
        data: request.toJson(),
      ),
    ).thenAnswer((_) async => envelope(quotationJson(status: 'Draft')));

    final q = await source.createQuotation(projectId, request);

    expect(q.id, quotationId);
  });

  test('updates a draft with PUT', () async {
    final request = QuotationRequestModel.fromDraft(draft());
    when(
      () => api.put<Object?>('quotations/$quotationId', data: request.toJson()),
    ).thenAnswer((_) async => envelope(quotationJson(status: 'Draft')));

    await source.updateQuotation(quotationId, request);

    verify(
      () => api.put<Object?>('quotations/$quotationId', data: request.toJson()),
    ).called(1);
  });

  test('submits, rejects and revises on their paths', () async {
    when(
      () => api.post<Object?>(
        any(),
        data: any(named: 'data'),
      ),
    ).thenAnswer((_) async => envelope(quotationJson(status: 'Draft')));

    await source.submitQuotation(quotationId);
    await source.rejectQuotation(quotationId, '  Scope unclear ');
    await source.reviseQuotation(quotationId);

    verify(() => api.post<Object?>('quotations/$quotationId/submit')).called(1);
    verify(
      () => api.post<Object?>(
        'quotations/$quotationId/reject',
        data: {'reason': 'Scope unclear'},
      ),
    ).called(1);
    verify(() => api.post<Object?>('quotations/$quotationId/revise')).called(1);
  });

  test('approve sends the Idempotency-Key and a notes object', () async {
    final key = IdempotencyKey('approve-1');
    when(
      () => api.post<Object?>(
        'quotations/$quotationId/approve',
        data: any(named: 'data'),
        options: any(named: 'options'),
      ),
    ).thenAnswer((_) async => envelope(quotationJson()));

    await source.approveQuotation(quotationId, idempotencyKey: key, notes: ' ');

    final captured = verify(
      () => api.post<Object?>(
        'quotations/$quotationId/approve',
        data: captureAny(named: 'data'),
        options: captureAny(named: 'options'),
      ),
    ).captured;
    expect(captured[0], {'notes': null});
    final options = captured[1] as ApiRequestOptions;
    expect(options.idempotencyKey, key);
    expect(options.resolvedHeaders['Idempotency-Key'], 'approve-1');
  });

  test('passes ApiClient exceptions through', () async {
    when(
      () => api.get<Object?>('quotations/$quotationId'),
    ).thenThrow(const ServerException('Not found', statusCode: 404));

    expect(
      () => source.getQuotation(quotationId),
      throwsA(isA<ServerException>()),
    );
  });
}
