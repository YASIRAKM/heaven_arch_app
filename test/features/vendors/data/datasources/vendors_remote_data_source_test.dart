import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/vendors/data/datasources/vendors_remote_data_source.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_request_model.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_draft.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger_period.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_list_query.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/mocks.dart';
import '../../fixtures/vendor_fixtures.dart';

void main() {
  late MockApiClient client;
  late VendorsRemoteDataSourceImpl source;

  setUp(() {
    client = MockApiClient();
    source = VendorsRemoteDataSourceImpl(client);
  });

  void stubGet(Object? body) => when(
    () => client.get<Object?>(
      any(),
      queryParameters: any(named: 'queryParameters'),
    ),
  ).thenAnswer((_) async => body);

  test('getVendors sends paging, search and archive filter', () async {
    stubGet(pagedVendorsJson());

    final page = await source.getVendors(
      const VendorListQuery(
        page: PageRequest(page: 2, search: ' Bright '),
        includeArchived: true,
      ),
    );

    expect(page.items.single.id, vendorId);
    expect(page.totalCount, 1);
    verify(
      () => client.get<Object?>(
        'vendors',
        queryParameters: {
          'page': 2,
          'pageSize': 25,
          'search': 'Bright',
          'includeArchived': 'true',
        },
      ),
    ).called(1);
  });

  test('getVendor unwraps one vendor', () async {
    stubGet({'data': vendorJson(), 'meta': <String, dynamic>{}});

    final vendor = await source.getVendor(vendorId);

    expect(vendor.name, 'Bright Electricals 1793039272');
    verify(() => client.get<Object?>('vendors/$vendorId')).called(1);
  });

  test('createVendor posts the request body', () async {
    final request = VendorRequestModel.fromDraft(
      VendorDraft(name: 'Bright', openingBalance: Decimal.zero),
    );
    when(
      () => client.post<Object?>(any(), data: any(named: 'data')),
    ).thenAnswer(
      (_) async => {'data': vendorJson(), 'meta': <String, Object?>{}},
    );

    await source.createVendor(request);

    verify(
      () => client.post<Object?>('vendors', data: request.toJson()),
    ).called(1);
  });

  test('updateVendor puts to the vendor path', () async {
    final request = VendorRequestModel.fromDraft(
      VendorDraft(name: 'Bright', openingBalance: Decimal.zero),
    );
    when(
      () => client.put<Object?>(any(), data: any(named: 'data')),
    ).thenAnswer(
      (_) async => {'data': vendorJson(), 'meta': <String, Object?>{}},
    );

    await source.updateVendor(vendorId, request);

    verify(
      () => client.put<Object?>('vendors/$vendorId', data: request.toJson()),
    ).called(1);
  });

  test('archiveVendor deletes the vendor path', () async {
    when(() => client.delete<Object?>(any())).thenAnswer((_) async => null);

    await source.archiveVendor(vendorId);

    verify(() => client.delete<Object?>('vendors/$vendorId')).called(1);
  });

  test('getVendorLedger sends the period as dates', () async {
    stubGet({'data': ledgerJson(), 'meta': <String, Object?>{}});

    final ledger = await source.getVendorLedger(
      vendorId,
      VendorLedgerPeriod(
        from: DateTime.utc(2026, 9),
        to: DateTime.utc(2026, 12, 31),
      ),
    );

    expect(ledger.entries, hasLength(2));
    verify(
      () => client.get<Object?>(
        'vendors/$vendorId/ledger',
        queryParameters: {'from': '2026-09-01', 'to': '2026-12-31'},
      ),
    ).called(1);
  });

  test('getVendorPayments parses the plain array', () async {
    stubGet({
      'data': [paymentJson()],
      'meta': <String, Object?>{},
    });

    final payments = await source.getVendorPayments(vendorId);

    expect(payments.single.reference, 'UPI-1793039273');
  });

  test('throws ServerException for a malformed payments body', () {
    stubGet({'data': 'oops', 'meta': <String, Object?>{}});

    expect(
      () => source.getVendorPayments(vendorId),
      throwsA(isA<ServerException>()),
    );
  });

  test('throws ServerException for a malformed date', () {
    stubGet({
      'data': {...vendorJson(), 'openingBalanceDate': '30/09/2026'},
      'meta': <String, Object?>{},
    });

    expect(() => source.getVendor(vendorId), throwsA(isA<ServerException>()));
  });

  test('passes ServerException from the client through', () {
    when(
      () => client.get<Object?>(
        any(),
        queryParameters: any(named: 'queryParameters'),
      ),
    ).thenThrow(const ServerException('Vendor not found', code: 'NOT_FOUND'));

    expect(() => source.getVendor(vendorId), throwsA(isA<ServerException>()));
  });
}
