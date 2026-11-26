import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook.dart';
import 'package:heavens_architecture/features/cashbook/domain/usecases/add_manual_cash_entry.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/cashbook_domain_fixtures.dart';
import '../../helpers/cashbook_mocks.dart';

void main() {
  late MockCashbookRepository repository;
  final key = IdempotencyKey('intent-1');

  setUpAll(() {
    registerFallbackValue(sampleEntryDraft());
    registerFallbackValue(key);
  });
  setUp(() => repository = MockCashbookRepository());

  test('delegates with the idempotency key and returns its result', () async {
    final expected = Right<Failure, CashbookEntry>(sampleEntry());
    when(
      () => repository.addManualEntry(draft: sampleEntryDraft(), key: key),
    ).thenAnswer((_) async => expected);

    final result = await AddManualCashEntry(
      repository,
    )(AddManualCashEntryParams(draft: sampleEntryDraft(), key: key));

    expect(result, expected);
  });

  test('rejects a zero amount and blank description before the API', () async {
    final draft = sampleEntryDraft().copyWith(amount: d('0'), description: '');

    final result = await AddManualCashEntry(
      repository,
    )(AddManualCashEntryParams(draft: draft, key: key));

    final failure = result.getLeft().toNullable()! as ValidationFailure;
    expect(failure.fields.keys, containsAll(['amount', 'description']));
    verifyNever(
      () => repository.addManualEntry(
        draft: any(named: 'draft'),
        key: any(named: 'key'),
      ),
    );
  });
}
