/// Header names the WorkLedger API reads.
abstract final class ApiHeaders {
  /// Optional on endpoints marked idempotent in `endpoints.md`.
  static const idempotencyKey = 'Idempotency-Key';
}
