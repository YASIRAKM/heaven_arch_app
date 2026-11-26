import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/sync/data_revision.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';

void main() {
  test('starts at zero for every topic', () {
    final c = ProviderContainer.test();

    for (final topic in DataTopic.values) {
      expect(c.read(dataRevisionProvider(topic)), 0);
    }
  });

  test('bump changes only its own topic', () {
    final c = ProviderContainer.test();

    c.read(dataRevisionProvider(DataTopic.clients).notifier).bump();

    expect(c.read(dataRevisionProvider(DataTopic.clients)), 1);
    expect(c.read(dataRevisionProvider(DataTopic.projects)), 0);
  });

  test('a material bill change also bumps the ledger revision', () {
    final c = ProviderContainer.test();

    c.read(dataRevisionProvider(DataTopic.materialBills).notifier).bump();

    expect(c.read(dataRevisionProvider(DataTopic.materialBills)), 1);
    expect(c.read(ledgerRevisionProvider), 1);
  });

  test('a client change leaves the ledger revision alone', () {
    final c = ProviderContainer.test();

    c.read(dataRevisionProvider(DataTopic.clients).notifier).bump();

    expect(c.read(ledgerRevisionProvider), 0);
  });
}
