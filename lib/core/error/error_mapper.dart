import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';

Failure mapErrorToFailure(Object error) => switch (error) {
  final ServerException e => _mapServer(e),
  NetworkException(:final message, :final kind) => Failure.network(
    message: message,
    kind: kind,
  ),
  CacheException(:final message) => Failure.cache(message: message),
  FileAccessException(:final message) => Failure.fileAccess(message: message),
  _ => const Failure.unexpected(),
};

/// Maps by `error.code` first, as the API contract says, and falls back on the
/// HTTP status when the response carried no recognised code.
Failure _mapServer(ServerException e) {
  final ServerException(:message, :code, :traceId, :fields) = e;
  return switch (code) {
    ApiErrorCodes.validation => Failure.validation(
      message: message,
      fields: fields,
      traceId: traceId,
    ),
    ApiErrorCodes.businessRule ||
    ApiErrorCodes.fileUploadFailed ||
    ApiErrorCodes.googleNotConfigured => Failure.businessRule(
      message: message,
      code: code,
      traceId: traceId,
    ),
    ApiErrorCodes.unauthenticated => Failure.unauthorized(
      message: message,
      traceId: traceId,
    ),
    ApiErrorCodes.forbidden => Failure.forbidden(
      message: message,
      traceId: traceId,
    ),
    ApiErrorCodes.notFound => Failure.notFound(
      message: message,
      traceId: traceId,
    ),
    ApiErrorCodes.conflict ||
    ApiErrorCodes.duplicateRecord ||
    ApiErrorCodes.idempotencyConflict => Failure.conflict(
      message: message,
      code: code,
      traceId: traceId,
    ),
    ApiErrorCodes.invalidState ||
    ApiErrorCodes.projectClosed => Failure.invalidState(
      message: message,
      code: code,
      traceId: traceId,
    ),
    ApiErrorCodes.rateLimited => Failure.rateLimited(
      message: message,
      traceId: traceId,
    ),
    _ => _mapByStatus(e),
  };
}

Failure _mapByStatus(ServerException e) {
  final ServerException(:message, :statusCode, :code, :traceId, :fields) = e;
  return switch (statusCode) {
    400 when fields.isNotEmpty => Failure.validation(
      message: message,
      fields: fields,
      traceId: traceId,
    ),
    401 => Failure.unauthorized(message: message, traceId: traceId),
    403 => Failure.forbidden(message: message, traceId: traceId),
    404 => Failure.notFound(message: message, traceId: traceId),
    409 => Failure.conflict(message: message, code: code, traceId: traceId),
    429 => Failure.rateLimited(message: message, traceId: traceId),
    _ => Failure.server(
      message: message,
      statusCode: statusCode,
      code: code,
      traceId: traceId,
    ),
  };
}

FutureEither<T> guard<T>(Future<T> Function() action) async {
  try {
    return Right(await action());
  } on Object catch (error) {
    return Left(mapErrorToFailure(error));
  }
}
