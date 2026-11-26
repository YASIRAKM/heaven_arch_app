import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_cash_account_model.dart';

/// Calls `GET cash-accounts` for the vendor payment form. Throws
/// `ServerException` or `NetworkException` only.
// ignore: one_member_abstracts, a read-only seam so the account list can be mocked.
abstract interface class VendorCashAccountsRemoteDataSource {
  Future<List<VendorCashAccountModel>> getCashAccounts();
}

final class VendorCashAccountsRemoteDataSourceImpl
    implements VendorCashAccountsRemoteDataSource {
  const VendorCashAccountsRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  static const _malformed = 'Unexpected response from the server.';

  @override
  Future<List<VendorCashAccountModel>> getCashAccounts() async {
    final body = await _client.get<Object?>('cash-accounts');
    return unwrapData(body, (data) {
      if (data is! List) throw const ServerException(_malformed);
      return [
        for (final item in data)
          if (item is Map<String, dynamic>)
            VendorCashAccountModel.fromJson(item)
          else
            throw const ServerException(_malformed),
      ];
    });
  }
}
