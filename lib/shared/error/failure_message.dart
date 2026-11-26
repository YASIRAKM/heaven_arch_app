import 'package:heavens_architecture/core/error/failures.dart';

/// The one place a [Failure] becomes user-facing text. The `switch` is
/// exhaustive, so a new failure type is a compile error here until handled.
///
/// Server-authored messages are shown as they are. Unexpected server errors
/// add the trace id so a support report can be matched to the server log.
String failureMessage(Failure failure) => switch (failure) {
  ValidationFailure(:final message) => message,
  BusinessRuleFailure(:final message) => message,
  UnauthorizedFailure(:final message) => message,
  ForbiddenFailure(:final message) => message,
  NotFoundFailure() => "Not found, or you don't have access.",
  ConflictFailure(:final message) => message,
  InvalidStateFailure(:final message) => message,
  RateLimitedFailure(:final message) => message,
  ServerFailure(:final message, :final traceId) => _withReference(
    message,
    traceId,
  ),
  // The diagnostic message is never shown; it can carry Dio internals.
  NetworkFailure(:final kind) => switch (kind) {
    NetworkErrorKind.noConnection => 'No internet connection',
    NetworkErrorKind.timeout =>
      'The server took too long to respond. Please try again.',
    NetworkErrorKind.badCertificate =>
      'Could not make a secure connection to the server.',
    NetworkErrorKind.cancelled => 'The request was cancelled.',
  },
  CacheFailure() => 'Could not read saved data on this device.',
  FileAccessFailure() => 'Could not open or save the file on this device.',
  UnexpectedFailure(:final message) => message,
};

/// First message per field of a validation failure, keyed by API field name,
/// in the shape forms use for inline errors. Empty for other failures.
Map<String, String> failureFieldErrors(Failure failure) => switch (failure) {
  ValidationFailure(:final fields) => {
    for (final MapEntry(:key, :value) in fields.entries)
      if (value.isNotEmpty) key: value.first,
  },
  _ => const {},
};

String _withReference(String message, String? traceId) =>
    traceId == null ? message : '$message\nReference: $traceId';
