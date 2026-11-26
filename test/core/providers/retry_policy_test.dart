import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/providers/retry_policy.dart';

void main() {
  test('noAutoRetry never schedules a retry', () {
    expect(noAutoRetry(0, Exception('offline')), isNull);
    expect(noAutoRetry(5, StateError('x')), isNull);
  });
}
