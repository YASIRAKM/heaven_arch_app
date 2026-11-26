import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/shared/widgets/module/form/idempotency_key_tracker.dart';

import '../module_fakes.dart';

void main() {
  late IdempotencyKeyTracker tracker;

  setUp(() => tracker = IdempotencyKeyTracker(SequentialKeyGenerator()));

  test('reuses the key when the same payload is retried', () {
    final first = tracker.keyFor('payload');
    expect(tracker.keyFor('payload'), first);
  });

  test('makes a new key when the payload changes', () {
    final first = tracker.keyFor('payload');
    expect(tracker.keyFor('changed'), isNot(first));
  });

  test('makes a new key after reset', () {
    final first = tracker.keyFor('payload');
    tracker.reset();
    expect(tracker.keyFor('payload'), isNot(first));
  });
}
