import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/utils/idempotency_key_generator.dart';

/// Hands out `key-1`, `key-2`, ... so tests can tell keys apart.
final class SequentialKeyGenerator implements IdempotencyKeyGenerator {
  int count = 0;

  @override
  IdempotencyKey generate() => IdempotencyKey('key-${++count}');
}

/// A row type for kit tests. Values come from the prototype's sample rows,
/// which are allowed as fixtures in `test/` only.
final class SampleClient {
  const SampleClient(this.id, this.name, this.place, this.credit);

  final String id;
  final String name;
  final String place;
  final String credit;
}

const sampleClients = [
  SampleClient('c1', 'Northstar Homes', 'Bengaluru', '₹25.4L'),
  SampleClient('c2', 'Hearthstone Build Co.', 'Mysuru', '₹18.7L'),
  SampleClient('c3', 'Bluehaven Developments', 'Chennai', '—'),
];

enum SampleFilter { all, active, onHold }

enum SampleCategory { newBuilding, renovation }
