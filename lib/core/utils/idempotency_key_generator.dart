import 'dart:math';

import 'package:heavens_architecture/core/usecase/idempotency_key.dart';

/// Creates a fresh [IdempotencyKey] for each logical submit.
// ignore: one_member_abstracts, a single-method seam so tests can fix the key.
abstract interface class IdempotencyKeyGenerator {
  IdempotencyKey generate();
}

/// Random UUID v4 text from a cryptographically secure source. Works on
/// every platform, including web, without a package.
final class RandomIdempotencyKeyGenerator implements IdempotencyKeyGenerator {
  RandomIdempotencyKeyGenerator([Random? random])
    : _random = random ?? Random.secure();

  final Random _random;

  @override
  IdempotencyKey generate() {
    final bytes = List<int>.generate(16, (_) => _random.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40; // version 4
    bytes[8] = (bytes[8] & 0x3f) | 0x80; // RFC 4122 variant
    final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    return IdempotencyKey(
      '${hex.substring(0, 8)}-${hex.substring(8, 12)}-'
      '${hex.substring(12, 16)}-${hex.substring(16, 20)}-${hex.substring(20)}',
    );
  }
}
