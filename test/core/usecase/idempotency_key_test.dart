import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';

void main() {
  group('IdempotencyKey', () {
    test('accepts up to 200 characters', () {
      expect(IdempotencyKey('a' * 200).value.length, 200);
    });

    test('rejects more than 200 characters', () {
      expect(() => IdempotencyKey('a' * 201), throwsArgumentError);
    });

    test('rejects a blank key', () {
      expect(() => IdempotencyKey('  '), throwsArgumentError);
    });

    test('compares by value', () {
      expect(IdempotencyKey('x'), IdempotencyKey('x'));
      expect(IdempotencyKey('x').hashCode, IdempotencyKey('x').hashCode);
    });
  });
}
