import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';

void main() {
  group('ApiRequestOptions.resolvedHeaders', () {
    test('adds the Idempotency-Key header', () {
      expect(
        ApiRequestOptions(idempotencyKey: IdempotencyKey('k')).resolvedHeaders,
        {'Idempotency-Key': 'k'},
      );
    });

    test('key overrides a same-named header', () {
      expect(
        ApiRequestOptions(
          headers: const {'Idempotency-Key': 'old', 'A': 'b'},
          idempotencyKey: IdempotencyKey('new'),
        ).resolvedHeaders,
        {'Idempotency-Key': 'new', 'A': 'b'},
      );
    });

    test('is empty by default', () {
      expect(const ApiRequestOptions().resolvedHeaders, isEmpty);
    });
  });
}
