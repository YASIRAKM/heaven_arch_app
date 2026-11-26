import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/utils/idempotency_key_generator.dart';

/// Keeps one `Idempotency-Key` per user intent (`dotnet-to-flutter.md`).
///
/// Retrying the same payload reuses the key, so the server replays instead
/// of writing twice. A changed payload is a new intent and gets a new key,
/// because the server answers `IDEMPOTENCY_CONFLICT` when a key is reused
/// with a different body. [reset] forces a new key after that conflict.
final class IdempotencyKeyTracker {
  IdempotencyKeyTracker(this._generator);

  final IdempotencyKeyGenerator _generator;
  IdempotencyKey? _key;
  Object? _payload;

  /// The key for [payload], which must have value equality.
  IdempotencyKey keyFor(Object payload) {
    final key = _key;
    if (key != null && payload == _payload) return key;
    _payload = payload;
    return _key = _generator.generate();
  }

  void reset() {
    _key = null;
    _payload = null;
  }
}
