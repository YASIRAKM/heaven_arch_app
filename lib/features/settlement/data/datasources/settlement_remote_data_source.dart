import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/settlement/data/models/settlement_json.dart';
import 'package:heavens_architecture/features/settlement/data/models/settlement_model.dart';

/// HTTP calls for settlements. Throws `ServerException` or
/// `NetworkException` (through [ApiClient]); the repository maps them.
abstract interface class SettlementRemoteDataSource {
  Future<SettlementModel> getPreview(String projectId);

  Future<List<SettlementModel>> listForProject(String projectId);

  Future<SettlementModel> create(
    String projectId,
    CreateSettlementRequestModel request,
  );

  Future<SettlementModel> get(String settlementId);

  Future<SettlementModel> finalize(String settlementId, IdempotencyKey key);
}

final class SettlementRemoteDataSourceImpl
    implements SettlementRemoteDataSource {
  const SettlementRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  static String _project(String id) => 'projects/${Uri.encodeComponent(id)}';

  static String _settlement(String id) =>
      'settlements/${Uri.encodeComponent(id)}';

  @override
  Future<SettlementModel> getPreview(String projectId) async {
    final body = await _client.get<Object?>(
      '${_project(projectId)}/settlement-preview',
    );
    return unwrapObject(body, SettlementModel.fromJson);
  }

  @override
  Future<List<SettlementModel>> listForProject(String projectId) async {
    final body = await _client.get<Object?>(
      '${_project(projectId)}/settlements',
    );
    return unwrapSettlementList(body, SettlementModel.fromJson);
  }

  @override
  Future<SettlementModel> create(
    String projectId,
    CreateSettlementRequestModel request,
  ) async {
    final body = await _client.post<Object?>(
      '${_project(projectId)}/settlements',
      data: request.toJson(),
    );
    return unwrapObject(body, SettlementModel.fromJson);
  }

  @override
  Future<SettlementModel> get(String settlementId) async {
    final body = await _client.get<Object?>(_settlement(settlementId));
    return unwrapObject(body, SettlementModel.fromJson);
  }

  @override
  Future<SettlementModel> finalize(
    String settlementId,
    IdempotencyKey key,
  ) async {
    final body = await _client.post<Object?>(
      '${_settlement(settlementId)}/finalize',
      options: ApiRequestOptions(idempotencyKey: key),
    );
    return unwrapObject(body, SettlementModel.fromJson);
  }
}
