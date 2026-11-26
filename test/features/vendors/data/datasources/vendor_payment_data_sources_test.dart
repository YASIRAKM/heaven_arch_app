import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/vendors/data/datasources/vendor_cash_accounts_remote_data_source.dart';
import 'package:heavens_architecture/features/vendors/data/datasources/vendors_remote_data_source.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_payment_request_model.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/mocks.dart';
import '../../fixtures/vendor_fixtures.dart';

void main() {
  late MockApiClient client;

  setUpAll(() => registerFallbackValue(const ApiRequestOptions()));

  setUp(() => client = MockApiClient());

  group('recordVendorPayment', () {
    final key = IdempotencyKey('7d0c7a52-1d1f-4f7e-9b0c-2a6f3f1e9a10');
    final request = VendorPaymentRequestModel.fromDraft(samplePaymentDraft());

    void stubPost(Object? body) => when(
      () => client.post<Object?>(
        any(),
        data: any(named: 'data'),
        options: any(named: 'options'),
      ),
    ).thenAnswer((_) async => body);

    test(
      'posts the body to the payments path with the Idempotency-Key',
      () async {
        stubPost({'data': paymentJson(), 'meta': <String, Object?>{}});

        final payment = await VendorsRemoteDataSourceImpl(
          client,
        ).recordVendorPayment(vendorId, request, key);

        final captured = verify(
          () => client.post<Object?>(
            'vendors/$vendorId/payments',
            data: captureAny(named: 'data'),
            options: captureAny(named: 'options'),
          ),
        ).captured;
        expect(captured[0], request.toJson());
        final options = captured[1] as ApiRequestOptions;
        expect(options.resolvedHeaders['Idempotency-Key'], key.value);
        expect(payment.id, '98361a83-ab43-43cc-af8b-45d9ae0549f2');
      },
    );

    test('throws ServerException for a body without data', () {
      stubPost({'meta': <String, Object?>{}});

      expect(
        () => VendorsRemoteDataSourceImpl(
          client,
        ).recordVendorPayment(vendorId, request, key),
        throwsA(isA<ServerException>()),
      );
    });

    test('passes a ServerException from the client through', () {
      when(
        () => client.post<Object?>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
        ),
      ).thenThrow(
        const ServerException(
          'Project is closed.',
          code: 'PROJECT_CLOSED',
          statusCode: 409,
        ),
      );

      expect(
        () => VendorsRemoteDataSourceImpl(
          client,
        ).recordVendorPayment(vendorId, request, key),
        throwsA(
          isA<ServerException>().having(
            (e) => e.code,
            'code',
            'PROJECT_CLOSED',
          ),
        ),
      );
    });
  });

  group('VendorCashAccountsRemoteDataSourceImpl', () {
    test('gets cash-accounts and parses the plain array', () async {
      when(() => client.get<Object?>(any())).thenAnswer(
        (_) async => {
          'data': [
            cashAccountJson(
              id: '44444444-4444-4444-8444-444444444441',
              name: 'Cash in hand',
              type: 'Cash',
              isDefault: true,
            ),
            cashAccountJson(),
          ],
          'meta': <String, Object?>{},
        },
      );

      final accounts = await VendorCashAccountsRemoteDataSourceImpl(
        client,
      ).getCashAccounts();

      expect(accounts.map((a) => a.name), ['Cash in hand', 'Bank']);
      verify(() => client.get<Object?>('cash-accounts')).called(1);
    });

    test('throws ServerException when data is not a list', () {
      when(() => client.get<Object?>(any())).thenAnswer(
        (_) async => {'data': <String, Object?>{}, 'meta': <String, Object?>{}},
      );

      expect(
        () => VendorCashAccountsRemoteDataSourceImpl(client).getCashAccounts(),
        throwsA(isA<ServerException>()),
      );
    });
  });
}
