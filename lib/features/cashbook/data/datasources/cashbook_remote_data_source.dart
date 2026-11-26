import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/network/query_parameters.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/cashbook/data/models/cash_account_model.dart';
import 'package:heavens_architecture/features/cashbook/data/models/cashbook_json.dart';
import 'package:heavens_architecture/features/cashbook/data/models/cashbook_model.dart';
import 'package:heavens_architecture/features/cashbook/data/models/cashbook_request_models.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_inputs.dart';

/// HTTP calls for `/cash-accounts` and `/cashbook`. Throws `ServerException`
/// or `NetworkException` (through [ApiClient]); repositories map them.
abstract interface class CashbookRemoteDataSource {
  Future<List<CashAccountModel>> listAccounts();

  Future<CashAccountModel> createAccount(CashAccountRequestModel request);

  Future<CashAccountModel> updateAccount(
    String accountId,
    CashAccountRequestModel request,
  );

  Future<CashbookModel> getCashbook(CashbookPeriod period);

  Future<CashbookEntryModel> addManualEntry(
    ManualCashEntryRequestModel request,
    IdempotencyKey key,
  );

  Future<List<CashbookEntryModel>> transfer(
    CashTransferRequestModel request,
    IdempotencyKey key,
  );

  /// Returns the server's `{ updated }` count.
  Future<int> reconcile(ReconcileRequestModel request);
}

final class CashbookRemoteDataSourceImpl implements CashbookRemoteDataSource {
  const CashbookRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  static const _accounts = 'cash-accounts';
  static const _cashbook = 'cashbook';

  @override
  Future<List<CashAccountModel>> listAccounts() async {
    final body = await _client.get<Object?>(_accounts);
    return unwrapCashbookList(body, CashAccountModel.fromJson);
  }

  @override
  Future<CashAccountModel> createAccount(
    CashAccountRequestModel request,
  ) async {
    final body = await _client.post<Object?>(_accounts, data: request.toJson());
    return unwrapObject(body, CashAccountModel.fromJson);
  }

  @override
  Future<CashAccountModel> updateAccount(
    String accountId,
    CashAccountRequestModel request,
  ) async {
    final body = await _client.put<Object?>(
      '$_accounts/${Uri.encodeComponent(accountId)}',
      data: request.toJson(),
    );
    return unwrapObject(body, CashAccountModel.fromJson);
  }

  @override
  Future<CashbookModel> getCashbook(CashbookPeriod period) async {
    final body = await _client.get<Object?>(
      _cashbook,
      queryParameters: buildQueryParameters(
        filters: {
          'from': period.from,
          'to': period.to,
          'accountId': period.accountId,
        },
      ),
    );
    return unwrapObject(body, CashbookModel.fromJson);
  }

  @override
  Future<CashbookEntryModel> addManualEntry(
    ManualCashEntryRequestModel request,
    IdempotencyKey key,
  ) async {
    final body = await _client.post<Object?>(
      '$_cashbook/entries',
      data: request.toJson(),
      options: ApiRequestOptions(idempotencyKey: key),
    );
    return unwrapObject(body, CashbookEntryModel.fromJson);
  }

  @override
  Future<List<CashbookEntryModel>> transfer(
    CashTransferRequestModel request,
    IdempotencyKey key,
  ) async {
    final body = await _client.post<Object?>(
      '$_cashbook/transfers',
      data: request.toJson(),
      options: ApiRequestOptions(idempotencyKey: key),
    );
    return unwrapCashbookList(body, CashbookEntryModel.fromJson);
  }

  @override
  Future<int> reconcile(ReconcileRequestModel request) async {
    final body = await _client.post<Object?>(
      '$_cashbook/reconcile',
      data: request.toJson(),
    );
    return unwrapObject(body, (json) {
      final updated = json['updated'];
      if (updated is int) return updated;
      throw const ServerException('Unexpected response from the server.');
    });
  }
}
