import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/network/query_parameters.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/audit/data/models/audit_event_model.dart';
import 'package:heavens_architecture/features/audit/domain/entities/audit_query.dart';

/// Calls `GET /audit`. Throws `ServerException` or `NetworkException`.
// ignore: one_member_abstracts, the API has a single audit read.
abstract interface class AuditRemoteDataSource {
  Future<Paged<AuditEventModel>> getAuditEvents(AuditQuery query);
}

final class AuditRemoteDataSourceImpl implements AuditRemoteDataSource {
  const AuditRemoteDataSourceImpl(this._client);

  static const _audit = 'audit';

  final ApiClient _client;

  @override
  Future<Paged<AuditEventModel>> getAuditEvents(AuditQuery query) async {
    final body = await _client.get<Object>(
      _audit,
      queryParameters: buildQueryParameters(
        page: query.page,
        filters: {
          'entityType': query.entityType,
          'entityId': query.entityId,
          'action': query.action,
          // `fromUtc`/`toUtc` bind to `DateTime?`, not `DateOnly`, so they
          // are sent as ISO 8601 UTC strings: `buildQueryParameters` would
          // shorten a DateTime to `yyyy-MM-dd`.
          'fromUtc': _utc(query.fromUtc),
          'toUtc': _utc(query.toUtc),
        },
      ),
    );
    return unwrapPaged(body, AuditEventModel.fromJson);
  }

  static String? _utc(DateTime? value) =>
      value == null ? null : const UtcDateTimeConverter().toJson(value);
}
