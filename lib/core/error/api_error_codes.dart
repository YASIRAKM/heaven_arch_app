/// The `error.code` values the WorkLedger API sends, from
/// `ExceptionHandlingMiddleware`, the idempotency filter, JWT events and the
/// rate limiter. Branch on these, never on message text.
abstract final class ApiErrorCodes {
  static const validation = 'VALIDATION_ERROR';
  static const businessRule = 'BUSINESS_RULE_VIOLATION';
  static const fileUploadFailed = 'FILE_UPLOAD_FAILED';
  static const googleNotConfigured = 'GOOGLE_NOT_CONFIGURED';
  static const unauthenticated = 'UNAUTHENTICATED';
  static const forbidden = 'FORBIDDEN';
  static const notFound = 'NOT_FOUND';
  static const duplicateRecord = 'DUPLICATE_RECORD';
  static const invalidState = 'INVALID_STATE';
  static const projectClosed = 'PROJECT_CLOSED';
  static const idempotencyConflict = 'IDEMPOTENCY_CONFLICT';
  static const conflict = 'CONFLICT';
  static const rateLimited = 'RATE_LIMITED';
  static const processingFailed = 'PROCESSING_FAILED';
  static const requestCancelled = 'REQUEST_CANCELLED';
  static const internalError = 'INTERNAL_ERROR';
}
