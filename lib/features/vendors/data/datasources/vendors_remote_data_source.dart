import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/network/query_parameters.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_ledger_model.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_model.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_payment_model.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_payment_request_model.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_request_model.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger_period.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_list_query.dart';

/// Calls the `/vendors` endpoints. Throws `ServerException` or
/// `NetworkException` only.
abstract interface class VendorsRemoteDataSource {
  Future<Paged<VendorModel>> getVendors(VendorListQuery query);

  Future<VendorModel> getVendor(String vendorId);

  Future<VendorModel> createVendor(VendorRequestModel request);

  Future<VendorModel> updateVendor(String vendorId, VendorRequestModel request);

  Future<void> archiveVendor(String vendorId);

  Future<VendorLedgerModel> getVendorLedger(
    String vendorId,
    VendorLedgerPeriod period,
  );

  Future<List<VendorPaymentModel>> getVendorPayments(String vendorId);

  /// `POST vendors/{id}/payments` with [key] as `Idempotency-Key`.
  Future<VendorPaymentModel> recordVendorPayment(
    String vendorId,
    VendorPaymentRequestModel request,
    IdempotencyKey key,
  );
}

final class VendorsRemoteDataSourceImpl implements VendorsRemoteDataSource {
  const VendorsRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  static const _vendors = 'vendors';

  static String _vendor(String id) => '$_vendors/${Uri.encodeComponent(id)}';

  @override
  Future<Paged<VendorModel>> getVendors(VendorListQuery query) async {
    final body = await _client.get<Object?>(
      _vendors,
      queryParameters: buildQueryParameters(
        page: query.page,
        filters: {
          'category': query.category,
          'includeArchived': query.includeArchived,
        },
      ),
    );
    return unwrapPaged(body, _parse(VendorModel.fromJson));
  }

  @override
  Future<VendorModel> getVendor(String vendorId) async {
    final body = await _client.get<Object?>(_vendor(vendorId));
    return unwrapObject(body, _parse(VendorModel.fromJson));
  }

  @override
  Future<VendorModel> createVendor(VendorRequestModel request) async {
    final body = await _client.post<Object?>(_vendors, data: request.toJson());
    return unwrapObject(body, _parse(VendorModel.fromJson));
  }

  @override
  Future<VendorModel> updateVendor(
    String vendorId,
    VendorRequestModel request,
  ) async {
    final body = await _client.put<Object?>(
      _vendor(vendorId),
      data: request.toJson(),
    );
    return unwrapObject(body, _parse(VendorModel.fromJson));
  }

  @override
  Future<void> archiveVendor(String vendorId) =>
      _client.delete<Object?>(_vendor(vendorId));

  @override
  Future<VendorLedgerModel> getVendorLedger(
    String vendorId,
    VendorLedgerPeriod period,
  ) async {
    final body = await _client.get<Object?>(
      '${_vendor(vendorId)}/ledger',
      queryParameters: buildQueryParameters(
        filters: {'from': period.from, 'to': period.to},
      ),
    );
    return unwrapObject(body, _parse(VendorLedgerModel.fromJson));
  }

  @override
  Future<List<VendorPaymentModel>> getVendorPayments(String vendorId) async {
    final body = await _client.get<Object?>('${_vendor(vendorId)}/payments');
    return unwrapData(body, (data) {
      if (data is! List) throw const ServerException(_malformed);
      return [
        for (final item in data)
          if (item is Map<String, dynamic>)
            _parse(VendorPaymentModel.fromJson)(item)
          else
            throw const ServerException(_malformed),
      ];
    });
  }

  @override
  Future<VendorPaymentModel> recordVendorPayment(
    String vendorId,
    VendorPaymentRequestModel request,
    IdempotencyKey key,
  ) async {
    final body = await _client.post<Object?>(
      '${_vendor(vendorId)}/payments',
      data: request.toJson(),
      options: ApiRequestOptions(idempotencyKey: key),
    );
    return unwrapObject(body, _parse(VendorPaymentModel.fromJson));
  }
}

const _malformed = 'Unexpected response from the server.';

/// A badly formatted value (a date or number that does not parse) becomes a
/// [ServerException]. A missing or mistyped field surfaces as a type error,
/// which `guard()` maps to an unexpected failure.
T Function(Map<String, dynamic>) _parse<T>(
  T Function(Map<String, dynamic>) fromJson,
) => (json) {
  try {
    return fromJson(json);
  } on FormatException {
    throw const ServerException(_malformed);
  }
};
