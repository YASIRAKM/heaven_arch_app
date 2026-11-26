import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/cashbook/domain/usecases/reconcile_cash_entries.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/cashbook_domain_fixtures.dart';
import '../../helpers/cashbook_mocks.dart';

void main() {
  late MockCashbookRepository repository;

  setUp(() => repository = MockCashbookRepository());

  test('delegates and returns the updated count', () async {
    when(
      () => repository.reconcile(entryIds: [transferEntryId], reconciled: true),
    ).thenAnswer((_) async => const Right<Failure, int>(1));

    final result = await ReconcileCashEntries(repository)(
      const ReconcileCashEntriesParams(
        entryIds: [transferEntryId],
        reconciled: true,
      ),
    );

    expect(result, const Right<Failure, int>(1));
  });

  test('rejects an empty or over-500 id list before the API', () async {
    final empty = await ReconcileCashEntries(repository)(
      const ReconcileCashEntriesParams(entryIds: [], reconciled: true),
    );
    final tooMany = await ReconcileCashEntries(repository)(
      ReconcileCashEntriesParams(
        entryIds: [for (var i = 0; i < 501; i++) 'id-$i'],
        reconciled: true,
      ),
    );

    expect(empty.getLeft().toNullable(), isA<ValidationFailure>());
    expect(tooMany.getLeft().toNullable(), isA<ValidationFailure>());
    verifyNever(
      () => repository.reconcile(
        entryIds: any(named: 'entryIds'),
        reconciled: any(named: 'reconciled'),
      ),
    );
  });
}
