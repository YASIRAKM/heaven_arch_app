import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/error/network_error_kind.dart';

export 'package:heavens_architecture/core/error/network_error_kind.dart';

part 'failures.freezed.dart';

/// Every way an operation can fail, as seen by domain and presentation.
///
/// Sealed, so each `switch` over it is exhaustive and a new case is a compile
/// error wherever it still needs handling.
@freezed
sealed class Failure with _$Failure {
  /// `VALIDATION_ERROR`: show [fields] inline on the matching inputs.
  const factory Failure.validation({
    required String message,
    @Default(<String, List<String>>{}) Map<String, List<String>> fields,
    String? traceId,
  }) = ValidationFailure;

  /// `BUSINESS_RULE_VIOLATION`, `FILE_UPLOAD_FAILED`, `GOOGLE_NOT_CONFIGURED`.
  const factory Failure.businessRule({
    required String message,
    String? code,
    String? traceId,
  }) = BusinessRuleFailure;

  /// `UNAUTHENTICATED`. Keeps the server message, so bad credentials do not
  /// read as an expired session.
  const factory Failure.unauthorized({
    @Default('Session expired. Please sign in again.') String message,
    String? traceId,
  }) = UnauthorizedFailure;

  /// `FORBIDDEN`: the role does not allow the action.
  const factory Failure.forbidden({
    required String message,
    String? traceId,
  }) = ForbiddenFailure;

  /// `NOT_FOUND`: missing, in another business, or not assigned to the user.
  const factory Failure.notFound({
    required String message,
    String? traceId,
  }) = NotFoundFailure;

  /// `CONFLICT`, `DUPLICATE_RECORD`, `IDEMPOTENCY_CONFLICT`.
  const factory Failure.conflict({
    required String message,
    String? code,
    String? traceId,
  }) = ConflictFailure;

  /// `INVALID_STATE`, `PROJECT_CLOSED`: refresh the record and show why.
  const factory Failure.invalidState({
    required String message,
    String? code,
    String? traceId,
  }) = InvalidStateFailure;

  /// `RATE_LIMITED`: wait before trying again.
  const factory Failure.rateLimited({
    required String message,
    String? traceId,
  }) = RateLimitedFailure;

  /// `INTERNAL_ERROR`, `PROCESSING_FAILED` and anything unrecognised.
  const factory Failure.server({
    required String message,
    int? statusCode,
    String? code,
    String? traceId,
  }) = ServerFailure;

  /// The request got no server response. [message] is diagnostic only; the
  /// UI text comes from [kind].
  const factory Failure.network({
    @Default('No internet connection') String message,
    @Default(NetworkErrorKind.noConnection) NetworkErrorKind kind,
  }) = NetworkFailure;

  const factory Failure.cache({required String message}) = CacheFailure;

  /// Picking, saving or opening a file on this device failed.
  const factory Failure.fileAccess({required String message}) =
      FileAccessFailure;

  const factory Failure.unexpected({
    @Default('Something went wrong') String message,
  }) = UnexpectedFailure;
}
