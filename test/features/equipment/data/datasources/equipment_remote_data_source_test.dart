import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/equipment/data/datasources/equipment_lookup_remote_data_source.dart';
import 'package:heavens_architecture/features/equipment/data/datasources/equipment_remote_data_source.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_enums.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_params.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/mocks.dart';
import '../../fixtures/equipment_fixtures.dart';

void main() {
  late MockApiClient client;
  late EquipmentRemoteDataSourceImpl source;

  setUpAll(() => registerFallbackValue(const ApiRequestOptions()));

  setUp(() {
    client = MockApiClient();
    source = EquipmentRemoteDataSourceImpl(client);
  });

  void stubGet(Object body) => when(
    () => client.get<Object>(
      any(),
      queryParameters: any(named: 'queryParameters'),
    ),
  ).thenAnswer((_) async => body);

  test('getAssetExpenses sends paging, search and every filter', () async {
    stubGet(pagedEnvelope([siteExpenseJson()]));

    final page = await source.getAssetExpenses(
      AssetExpenseListQuery(
        page: const PageRequest(page: 2, search: 'diesel'),
        kind: AssetExpenseKind.siteExpense,
        status: ExpenseStatus.active,
        category: 'Fuel',
        projectId: projectId,
        from: DateTime.utc(2026, 10),
        to: DateTime.utc(2026, 10, 31),
      ),
    );

    expect(page.items.single.id, siteExpenseId);
    verify(
      () => client.get<Object>(
        'assets-and-expenses',
        queryParameters: {
          'page': 2,
          'pageSize': 25,
          'search': 'diesel',
          'kind': 'SiteExpense',
          'status': 'Active',
          'category': 'Fuel',
          'projectId': projectId,
          'from': '2026-10-01',
          'to': '2026-10-31',
        },
      ),
    ).called(1);
  });

  test('getAssetExpense reads one record by id', () async {
    when(
      () => client.get<Object>(any()),
    ).thenAnswer((_) async => envelope(overheadJson()));

    final model = await source.getAssetExpense(overheadId);

    expect(model.name, 'Office rent - October');
    verify(
      () => client.get<Object>('assets-and-expenses/$overheadId'),
    ).called(1);
  });

  test(
    'createAssetExpense posts the request with the idempotency key',
    () async {
      when(
        () => client.post<Object>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
        ),
      ).thenAnswer((_) async => envelope(overheadJson()));
      final key = IdempotencyKey('intent-1');

      await source.createAssetExpense(
        CreateAssetExpenseParams(draft: overheadDraft, idempotencyKey: key),
      );

      final captured = verify(
        () => client.post<Object>(
          'assets-and-expenses',
          data: captureAny(named: 'data'),
          options: captureAny(named: 'options'),
        ),
      ).captured;
      expect(captured[0], overheadRequestJson());
      expect((captured[1] as ApiRequestOptions).idempotencyKey, key);
    },
  );

  test('correctAssetExpense uses PUT on the record', () async {
    when(
      () => client.put<Object>(any(), data: any(named: 'data')),
    ).thenAnswer((_) async => envelope(overheadJson()));

    await source.correctAssetExpense(
      CorrectAssetExpenseParams(expenseId: overheadId, draft: overheadDraft),
    );

    verify(
      () => client.put<Object>(
        'assets-and-expenses/$overheadId',
        data: overheadRequestJson(),
      ),
    ).called(1);
  });

  test('voidAssetExpense sends the reason as a query parameter', () async {
    when(
      () => client.delete<Object>(
        any(),
        queryParameters: any(named: 'queryParameters'),
      ),
    ).thenAnswer((_) async => null);

    await source.voidAssetExpense(
      const VoidAssetExpenseParams(expenseId: overheadId, reason: 'Twice'),
    );

    verify(
      () => client.delete<Object>(
        'assets-and-expenses/$overheadId',
        queryParameters: {'reason': 'Twice'},
      ),
    ).called(1);
  });

  test('a malformed body throws ServerException', () async {
    stubGet({'unexpected': true});

    expect(
      () => source.getAssetExpenses(const AssetExpenseListQuery()),
      throwsA(isA<ServerException>()),
    );
  });

  group('EquipmentLookupRemoteDataSourceImpl', () {
    late EquipmentLookupRemoteDataSourceImpl lookup;

    setUp(() => lookup = EquipmentLookupRemoteDataSourceImpl(client));

    test('reads the first 200 vehicles', () async {
      stubGet(
        pagedEnvelope([
          {
            'id': 'v-1',
            'name': 'Tata 407',
            'registrationNumber': 'KA01AB1234',
          },
        ]),
      );

      final options = await lookup.getVehicleOptions();

      expect(options.single.name, 'Tata 407');
      verify(
        () => client.get<Object>(
          'vehicles',
          queryParameters: {'page': 1, 'pageSize': 200},
        ),
      ).called(1);
    });

    test('drops inactive cash accounts', () async {
      when(() => client.get<Object>('cash-accounts')).thenAnswer(
        (_) async => envelope([
          {'id': 'a1', 'name': 'Cash', 'type': 'Cash', 'isActive': true},
          {'id': 'a2', 'name': 'Old bank', 'type': 'Bank', 'isActive': false},
        ]),
      );

      final options = await lookup.getCashAccountOptions();

      expect(options.map((o) => o.id), ['a1']);
    });
  });

  test('getMonthToDateOverheads reads the dashboard with no range', () async {
    when(
      () => client.get<Object>('reports/dashboard'),
    ).thenAnswer((_) async => envelope(dashboardJson()));

    final total = await source.getMonthToDateOverheads();

    expect(total, overheadTotal);
    verify(() => client.get<Object>('reports/dashboard')).called(1);
  });
}
