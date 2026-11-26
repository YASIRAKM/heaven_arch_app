import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/utils/idempotency_key_generator.dart';

final _uuidV4 = RegExp(
  r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
);

void main() {
  group('RandomIdempotencyKeyGenerator', () {
    test('produces UUID v4 text', () {
      final key = RandomIdempotencyKeyGenerator().generate();
      expect(key.value, matches(_uuidV4));
    });

    test('produces a new key each time', () {
      final generator = RandomIdempotencyKeyGenerator();
      final keys = {for (var i = 0; i < 200; i++) generator.generate()};
      expect(keys, hasLength(200));
    });

    test('is deterministic with a seeded source', () {
      final a = RandomIdempotencyKeyGenerator(Random(1)).generate();
      final b = RandomIdempotencyKeyGenerator(Random(1)).generate();
      expect(a, b);
    });
  });

  test('idempotencyKeyGeneratorProvider exposes the abstraction', () {
    final container = ProviderContainer.test();
    expect(
      container.read(idempotencyKeyGeneratorProvider),
      isA<IdempotencyKeyGenerator>(),
    );
  });
}
