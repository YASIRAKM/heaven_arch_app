import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/network/query_parameters.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/reports/data/models/export_job_model.dart';
import 'package:heavens_architecture/features/reports/data/models/export_request_model.dart';
import 'package:heavens_architecture/features/reports/data/models/share_link_model.dart';

/// `/exports` and `/shares` endpoints. Throws `ServerException` /
/// `NetworkException`.
abstract interface class ExportsRemoteDataSource {
  Future<ExportJobModel> createExport(
    ExportRequestModel request, {
    required IdempotencyKey idempotencyKey,
  });

  Future<Paged<ExportJobModel>> listExports(PageRequest page);

  Future<ExportJobModel> getExport(String exportId);

  Future<List<ShareLinkModel>> listShares();

  Future<ShareLinkModel> createShare(ShareRequestModel request);

  Future<void> revokeShare(String shareId);
}

final class ExportsRemoteDataSourceImpl implements ExportsRemoteDataSource {
  const ExportsRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  static const _exports = 'exports';
  static const _shares = 'shares';

  @override
  Future<ExportJobModel> createExport(
    ExportRequestModel request, {
    required IdempotencyKey idempotencyKey,
  }) async => unwrapObject(
    await _client.post<Object?>(
      _exports,
      data: request.toJson(),
      options: ApiRequestOptions(idempotencyKey: idempotencyKey),
    ),
    ExportJobModel.fromJson,
  );

  @override
  Future<Paged<ExportJobModel>> listExports(PageRequest page) async =>
      unwrapPaged(
        await _client.get<Object?>(
          _exports,
          // The API has no search on exports, so only paging is sent.
          queryParameters: buildQueryParameters(
            page: PageRequest(page: page.page, pageSize: page.pageSize),
          ),
        ),
        ExportJobModel.fromJson,
      );

  @override
  Future<ExportJobModel> getExport(String exportId) async => unwrapObject(
    await _client.get<Object?>('$_exports/${Uri.encodeComponent(exportId)}'),
    ExportJobModel.fromJson,
  );

  @override
  Future<List<ShareLinkModel>> listShares() async =>
      unwrapData(await _client.get<Object?>(_shares), _shareList);

  @override
  Future<ShareLinkModel> createShare(ShareRequestModel request) async =>
      unwrapObject(
        await _client.post<Object?>(_shares, data: request.toJson()),
        ShareLinkModel.fromJson,
      );

  @override
  Future<void> revokeShare(String shareId) async {
    await _client.delete<Object?>('$_shares/${Uri.encodeComponent(shareId)}');
  }

  /// `GET /shares` is not paged: `data` is a plain array.
  static List<ShareLinkModel> _shareList(Object? data) {
    if (data is! List) throw const ServerException(_malformed);
    return [
      for (final item in data)
        if (item is Map<String, dynamic>)
          ShareLinkModel.fromJson(item)
        else
          throw const ServerException(_malformed),
    ];
  }

  static const _malformed = 'Unexpected response from the server.';
}
