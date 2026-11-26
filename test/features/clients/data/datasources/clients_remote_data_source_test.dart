import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/clients/data/datasources/clients_remote_data_source.dart';
import 'package:heavens_architecture/features/clients/data/models/client_request_model.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client_removal.dart';
import 'package:heavens_architecture/features/clients/domain/entities/clients_query.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/mocks.dart';
import '../../fixtures/clients_fixtures.dart';

void main() {
  late MockApiClient api;
  late ClientsRemoteDataSourceImpl source;

  setUp(() {
    api = MockApiClient();
    source = ClientsRemoteDataSourceImpl(api);
  });

  group('getClients', () {
    test('sends paging and search, and parses the page', () async {
      when(
        () => api.get<Object?>(
          'clients',
          queryParameters: any(named: 'queryParameters'),
        ),
      ).thenAnswer((_) async => pagedEnvelope([clientJson()]));

      final page = await source.getClients(
        const ClientsQuery(page: PageRequest(page: 2, search: 'Sharma')),
      );

      expect(page.items.single.name, 'Mr. Rahul Sharma');
      final query =
          verify(
                () => api.get<Object?>(
                  'clients',
                  queryParameters: captureAny(named: 'queryParameters'),
                ),
              ).captured.single
              as Map<String, dynamic>;
      expect(query, {'page': 2, 'pageSize': 25, 'search': 'Sharma'});
    });

    test('adds includeArchived only when asked', () async {
      when(
        () => api.get<Object?>(
          'clients',
          queryParameters: any(named: 'queryParameters'),
        ),
      ).thenAnswer((_) async => pagedEnvelope(const []));

      await source.getClients(const ClientsQuery(includeArchived: true));

      final query =
          verify(
                () => api.get<Object?>(
                  'clients',
                  queryParameters: captureAny(named: 'queryParameters'),
                ),
              ).captured.single
              as Map<String, dynamic>;
      expect(query['includeArchived'], 'true');
    });

    test('throws ServerException for a malformed envelope', () async {
      when(
        () => api.get<Object?>(
          'clients',
          queryParameters: any(named: 'queryParameters'),
        ),
      ).thenAnswer((_) async => const {'data': 'nope'});

      expect(
        () => source.getClients(const ClientsQuery()),
        throwsA(isA<ServerException>()),
      );
    });
  });

  test('getClient reads clients/{id}', () async {
    when(
      () => api.get<Object?>('clients/c1'),
    ).thenAnswer((_) async => envelope(clientJson(id: 'c1')));

    final client = await source.getClient('c1');

    expect(client.id, 'c1');
  });

  test('createClient posts the request body', () async {
    when(
      () => api.post<Object?>('clients', data: any(named: 'data')),
    ).thenAnswer((_) async => envelope(clientJson()));
    const request = ClientRequestModel(name: 'Mr. Rahul Sharma');

    await source.createClient(request);

    verify(
      () => api.post<Object?>('clients', data: request.toJson()),
    ).called(1);
  });

  test('updateClient puts to clients/{id}', () async {
    when(
      () => api.put<Object?>('clients/c1', data: any(named: 'data')),
    ).thenAnswer((_) async => envelope(clientJson(id: 'c1')));

    final client = await source.updateClient(
      'c1',
      const ClientRequestModel(name: 'A'),
    );

    expect(client.id, 'c1');
  });

  test('removeClient deletes clients/{id} and reads the result', () async {
    when(() => api.delete<Object?>('clients/c1')).thenAnswer(
      (_) async => envelope(const {'deleted': false, 'archived': true}),
    );

    final result = await source.removeClient('c1');

    expect(result.toEntity(), ClientRemoval.archived);
  });
}
