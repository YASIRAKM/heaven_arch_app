import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/fleet/data/datasources/fleet_lookup_remote_data_source.dart';
import 'package:heavens_architecture/features/fleet/data/datasources/fleet_remote_data_source.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_enums.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/mocks.dart';
import '../../fixtures/fleet_fixtures.dart';

void main() {
  late MockApiClient client;
  late FleetRemoteDataSourceImpl source;

  setUp(() {
    client = MockApiClient();
    source = FleetRemoteDataSourceImpl(client);
  });

  test('getVehicles sends paging, search and the PascalCase status', () async {
    when(
      () => client.get<Object>(
        any(),
        queryParameters: any(named: 'queryParameters'),
      ),
    ).thenAnswer((_) async => pagedEnvelope([vehicleJson()]));

    final page = await source.getVehicles(
      const VehicleListQuery(
        page: PageRequest(page: 2, search: 'tata'),
        status: VehicleStatus.active,
      ),
    );

    expect(page.items.single.registrationNumber, 'KA1793039277');
    verify(
      () => client.get<Object>(
        'vehicles',
        queryParameters: {
          'page': 2,
          'pageSize': 25,
          'search': 'tata',
          'status': 'Active',
        },
      ),
    ).called(1);
  });

  test('getVehicleLedger sends the period as dates', () async {
    when(
      () => client.get<Object>(
        any(),
        queryParameters: any(named: 'queryParameters'),
      ),
    ).thenAnswer((_) async => envelope(ledgerJson()));

    await source.getVehicleLedger(
      VehicleLedgerQuery(
        vehicleId: vehicleId,
        period: FleetPeriod(
          from: DateTime.utc(2026, 10),
          to: DateTime.utc(2026, 10, 31),
        ),
      ),
    );

    verify(
      () => client.get<Object>(
        'vehicles/$vehicleId/transactions',
        queryParameters: {'from': '2026-10-01', 'to': '2026-10-31'},
      ),
    ).called(1);
  });

  test('recordTransaction sends the idempotency key', () async {
    final key = IdempotencyKey('key-1');
    when(
      () => client.post<Object>(
        any(),
        data: any(named: 'data'),
        options: any(named: 'options'),
      ),
    ).thenAnswer((_) async => envelope(fuelTransactionJson()));

    final saved = await source.recordTransaction(
      RecordVehicleTransactionParams(
        vehicleId: vehicleId,
        draft: expenseDraft,
        idempotencyKey: key,
      ),
    );

    expect(saved.id, '6229ad79-b724-41d4-8c04-e1e98b556008');
    final options =
        verify(
              () => client.post<Object>(
                'vehicles/$vehicleId/transactions',
                data: any(named: 'data'),
                options: captureAny(named: 'options'),
              ),
            ).captured.single
            as ApiRequestOptions;
    expect(options.idempotencyKey, key);
  });

  test('correctTransaction uses PUT on the entry', () async {
    when(
      () => client.put<Object>(any(), data: any(named: 'data')),
    ).thenAnswer((_) async => envelope(fuelTransactionJson()));

    await source.correctTransaction(
      CorrectVehicleTransactionParams(
        vehicleId: vehicleId,
        transactionId: 'tx-1',
        draft: expenseDraft,
      ),
    );

    verify(
      () => client.put<Object>(
        'vehicles/$vehicleId/transactions/tx-1',
        data: any(named: 'data'),
      ),
    ).called(1);
  });

  test('voidTransaction sends the reason as a query parameter', () async {
    when(
      () => client.delete<Object>(
        any(),
        queryParameters: any(named: 'queryParameters'),
      ),
    ).thenAnswer((_) async => null);

    await source.voidTransaction(
      const VoidVehicleTransactionParams(
        vehicleId: vehicleId,
        transactionId: 'tx-1',
        reason: 'Duplicate',
      ),
    );

    verify(
      () => client.delete<Object>(
        'vehicles/$vehicleId/transactions/tx-1',
        queryParameters: {'reason': 'Duplicate'},
      ),
    ).called(1);
  });

  test('getFleetReport calls the vehicles report', () async {
    when(
      () => client.get<Object>(
        any(),
        queryParameters: any(named: 'queryParameters'),
      ),
    ).thenAnswer((_) async => envelope(reportJson()));

    final report = await source.getFleetReport(const FleetPeriod());

    expect(report.rows, hasLength(2));
    verify(
      () => client.get<Object>(
        'reports/vehicles',
        queryParameters: <String, dynamic>{},
      ),
    ).called(1);
  });

  test('a malformed body throws ServerException', () async {
    when(
      () => client.get<Object>(any()),
    ).thenAnswer((_) async => {'unexpected': true});

    expect(
      () => source.getVehicle(vehicleId),
      throwsA(isA<ServerException>()),
    );
  });

  group('FleetLookupRemoteDataSourceImpl', () {
    late FleetLookupRemoteDataSourceImpl lookups;
    setUp(() => lookups = FleetLookupRemoteDataSourceImpl(client));

    test('reads project names and client names from the first page', () async {
      when(
        () => client.get<Object>(
          any(),
          queryParameters: any(named: 'queryParameters'),
        ),
      ).thenAnswer(
        (_) async => pagedEnvelope([
          {
            'id': 'p1',
            'name': 'Villa - Whitefield',
            'clientName': 'Mr. Rahul Sharma',
          },
        ]),
      );

      final projects = await lookups.getProjectOptions();

      expect(projects.single.detail, 'Mr. Rahul Sharma');
      verify(
        () => client.get<Object>(
          'projects',
          queryParameters: {'page': 1, 'pageSize': 200},
        ),
      ).called(1);
    });

    test('drops inactive cash accounts', () async {
      when(() => client.get<Object>('cash-accounts')).thenAnswer(
        (_) async => envelope([
          {
            'id': 'a1',
            'name': 'Cash in hand',
            'type': 'Cash',
            'isActive': true,
          },
          {'id': 'a2', 'name': 'Old bank', 'type': 'Bank', 'isActive': false},
        ]),
      );

      final accounts = await lookups.getCashAccountOptions();

      expect(accounts.map((a) => a.id), ['a1']);
    });
  });
}
