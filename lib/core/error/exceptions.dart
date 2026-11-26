import 'package:heavens_architecture/core/error/network_error_kind.dart';

sealed class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// An error response from the API, parsed from
/// `{ error: { code, message, fields, traceId } }`.
final class ServerException extends AppException {
  const ServerException(
    super.message, {
    this.statusCode,
    this.code,
    this.fields = const {},
    this.traceId,
  });

  final int? statusCode;

  /// Stable API error code, see `ApiErrorCodes`. Null when the response had
  /// no error envelope.
  final String? code;

  /// Validation messages keyed by camelCase field path (`lines[0].quantity`).
  final Map<String, List<String>> fields;

  /// Server trace id, for matching a support report to the server log.
  final String? traceId;
}

/// The request never got a server response. [message] is diagnostic text for
/// logs only; the UI shows a fixed message chosen from [kind].
final class NetworkException extends AppException {
  const NetworkException(
    super.message, {
    this.kind = NetworkErrorKind.noConnection,
  });

  final NetworkErrorKind kind;
}

final class CacheException extends AppException {
  const CacheException(super.message);
}

/// A file could not be picked, saved or opened on this device (a picker or
/// launcher plugin failed). The user cancelling is not an error.
final class FileAccessException extends AppException {
  const FileAccessException(super.message);
}
