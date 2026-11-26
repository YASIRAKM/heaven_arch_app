import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';

void main() {
  test('starts at zero', () {
    final container = ProviderContainer.test();

    expect(container.read(ledgerRevisionProvider), 0);
  });

  test('bump increments the revision', () {
    final container = ProviderContainer.test()
      ..read(ledgerRevisionProvider.notifier).bump()
      ..read(ledgerRevisionProvider.notifier).bump();

    expect(container.read(ledgerRevisionProvider), 2);
  });

  test('a read that watches the revision reloads after a bump', () async {
    var loads = 0;
    final reader = FutureProvider.autoDispose<int>((ref) async {
      ref.watch(ledgerRevisionProvider);
      return ++loads;
    });
    final container = ProviderContainer.test();
    final sub = container.listen(reader, (_, _) {});
    addTearDown(sub.close);
    await container.read(reader.future);

    container.read(ledgerRevisionProvider.notifier).bump();
    final reloaded = await container.read(reader.future);

    expect(reloaded, 2);
  });
}
