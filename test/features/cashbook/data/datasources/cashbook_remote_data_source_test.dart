import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/cashbook/data/datasources/cashbook_remote_data_source.dart';
import 'package:heavens_architecture/features/cashbook/data/models/cash_account_model.dart';
import 'package:heavens_architecture/features/cashbook/data/models/cashbook_request_models.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_inputs.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/mocks.dart';
import '../../fixtures/cashbook_domain_fixtures.dart';

void main() {
  late MockApiClient api;
  late CashbookRemoteDataSourceImpl source;
  final key = IdempotencyKey('intent-1');

  setUpAll(() => registerFallbackValue(const ApiRequestOptions()));

  setUp(() {
    api = MockApiClient();
    source = CashbookRemoteDataSourceImpl(api);
  });

  void stubPost(String path, Object? body) => when(
    () => api.post<Object?>(
      path,
      data: any(named: 'data'),
      options: any(named: 'options'),
    ),
  ).thenAnswer((_) async => body);

  List<Object?> sent(String path) => verify(
    () => api.post<Object?>(
      path,
      data: captureAny(named: 'data'),
      options: captureAny(named: 'options'),
    ),
  ).captured;

  test('listAccounts reads cash-accounts', () async {
    when(
      () => api.get<Object?>('cash-accounts'),
    ).thenAnswer((_) async => envelope([cashAccountJson(), bankAccountJson()]));

    final list = await source.listAccounts();

    expect(list.map((m) => m.toEntity()), [
      sampleCashAccount(),
      sampleBankAccount(),
    ]);
  });

  test('createAccount posts without an idempotency key', () async {
    stubPost('cash-accounts', envelope(cashAccountJson()));

    await source.createAccount(CashAccountRequestModel(sampleAccountDraft()));

    final captured = sent('cash-accounts');
    expect((captured[0]! as Map)['name'], 'Petty cash');
    expect(captured[1], isNull);
  });

  test('updateAccount puts to the account path', () async {
    when(
      () => api.put<Object?>(
        'cash-accounts/$bankAccountId',
        data: any(named: 'data'),
      ),
    ).thenAnswer((_) async => envelope(bankAccountJson()));

    final saved = await source.updateAccount(
      bankAccountId,
      CashAccountRequestModel(sampleAccountDraft(name: 'Bank')),
    );

    expect(saved.toEntity(), sampleBankAccount());
  });

  test('getCashbook sends from, to and drops a null account', () async {
    when(
      () => api.get<Object?>(
        'cashbook',
        queryParameters: any(named: 'queryParameters'),
      ),
    ).thenAnswer((_) async => envelope(cashbookJson()));

    final book = await source.getCashbook(
      CashbookPeriod(
        from: DateTime.utc(2026, 10),
        to: DateTime.utc(2026, 12, 31),
      ),
    );

    expect(book.toEntity(), sampleCashbook());
    final query =
        verify(
              () => api.get<Object?>(
                'cashbook',
                queryParameters: captureAny(named: 'queryParameters'),
              ),
            ).captured.single
            as Map;
    expect(query, {'from': '2026-10-01', 'to': '2026-12-31'});
  });

  test('addManualEntry sends the Idempotency-Key', () async {
    stubPost('cashbook/entries', envelope(transferOutJson()));

    await source.addManualEntry(
      ManualCashEntryRequestModel(sampleEntryDraft()),
      key,
    );

    final options = sent('cashbook/entries')[1]! as ApiRequestOptions;
    expect(options.resolvedHeaders['Idempotency-Key'], 'intent-1');
  });

  test('transfer sends the key and returns both entries', () async {
    stubPost(
      'cashbook/transfers',
      envelope([transferOutJson(), transferInJson()]),
    );

    final entries = await source.transfer(
      CashTransferRequestModel(sampleTransferDraft()),
      key,
    );

    expect(entries, hasLength(2));
    final options = sent('cashbook/transfers')[1]! as ApiRequestOptions;
    expect(options.idempotencyKey, key);
  });

  test('reconcile parses the updated count and sends no key', () async {
    stubPost('cashbook/reconcile', envelope({'updated': 1}));

    final updated = await source.reconcile(
      const ReconcileRequestModel(
        entryIds: [transferEntryId],
        reconciled: true,
      ),
    );

    expect(updated, 1);
    expect(sent('cashbook/reconcile')[1], isNull);
  });

  test('throws ServerException on a malformed envelope', () async {
    when(() => api.get<Object?>('cash-accounts')).thenAnswer((_) async => {});

    expect(source.listAccounts, throwsA(isA<ServerException>()));
  });
}
