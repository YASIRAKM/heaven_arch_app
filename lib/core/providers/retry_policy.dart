/// Retry policy for read providers: never retry automatically.
///
/// Riverpod 3 retries a failed provider with backoff by default. A failure
/// here is either a server answer (forbidden, not found, validation, rate
/// limited) or a lost connection, and every screen offers "Try again", so a
/// 403 or 429 is never hammered (`wiring.md`, failure table). Use it as
/// `@Riverpod(retry: noAutoRetry)`.
Duration? noAutoRetry(int retryCount, Object error) => null;
