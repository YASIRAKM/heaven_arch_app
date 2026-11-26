import 'package:freezed_annotation/freezed_annotation.dart';

/// Key for an idempotent write (`Idempotency-Key` header).
///
/// Create one per user intent (for example when a submit begins), reuse it
/// when retrying the same request, and create a new one when the payload
/// changes or the API answers `IDEMPOTENCY_CONFLICT`. The server keeps keys
/// for 24 hours and accepts at most [maxLength] characters.
@immutable
final class IdempotencyKey {
  IdempotencyKey(this.value) {
    if (value.trim().isEmpty || value.length > maxLength) {
      throw ArgumentError.value(
        value,
        'value',
        'Must be 1 to $maxLength characters',
      );
    }
  }

  static const maxLength = 200;

  final String value;

  @override
  bool operator ==(Object other) =>
      other is IdempotencyKey && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}
