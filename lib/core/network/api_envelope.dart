import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';

/// Helpers for the API success envelope `{ data, meta }`. Data sources call
/// these on the body `ApiClient` returns; a malformed body throws
/// [ServerException], which `guard()` turns into a failure.

const _malformed = 'Unexpected response from the server.';

/// Returns `parse(body.data)`. `data` may be `null` (`ApiResponse<T>.Data` is
/// nullable), but the key must be present.
T unwrapData<T>(Object? body, T Function(Object? data) parse) {
  if (body is! Map || !body.containsKey('data')) {
    throw const ServerException(_malformed);
  }
  return parse(body['data']);
}

/// Unwraps a JSON object payload, the common case for single records.
T unwrapObject<T>(Object? body, T Function(Json json) parse) =>
    unwrapData(body, (data) {
      if (data is! Map<String, dynamic>) {
        throw const ServerException(_malformed);
      }
      return parse(data);
    });

/// Unwraps a paged list: `data` is an array of objects and `meta` carries
/// `page`, `pageSize`, `totalCount` and `totalPages`.
Paged<T> unwrapPaged<T>(Object? body, T Function(Json json) parseItem) {
  if (body is! Map) throw const ServerException(_malformed);
  final data = body['data'];
  final meta = body['meta'];
  if (data is! List || meta is! Map) throw const ServerException(_malformed);
  return Paged<T>(
    items: [
      for (final item in data)
        if (item is Map<String, dynamic>)
          parseItem(item)
        else
          throw const ServerException(_malformed),
    ],
    page: _int(meta['page']),
    pageSize: _int(meta['pageSize']),
    totalCount: _int(meta['totalCount']),
    totalPages: _int(meta['totalPages']),
  );
}

int _int(Object? value) {
  if (value is int) return value;
  if (value is num && value == value.truncate()) return value.toInt();
  throw const ServerException(_malformed);
}
