import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook.dart';
import 'package:heavens_architecture/features/cashbook/domain/usecases/transfer_cash.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/cashbook_domain_fixtures.dart';
import '../../helpers/cashbook_mocks.dart';

void main() {
  late MockCashbookRepository repository;
  final key = IdempotencyKey('intent-1');

  setUpAll(() {
    registerFallbackValue(sampleTransferDraft());
    registerFallbackValue(key);
  });
  setUp(() => repository = MockCashbookRepository());

  test('delegates with the idempotency key and returns its result', () async {
    final expected = Right<Failure, List<CashbookEntry>>([
      sampleEntry(),
      sampleEntry(id: 'in'),
    ]);
    when(
      () => repository.transfer(draft: sampleTransferDraft(), key: key),
    ).thenAnswer((_) async => expected);

    final result = await TransferCash(
      repository,
    )(TransferCashParams(draft: sampleTransferDraft(), key: key));

    expect(result, expected);
  });

  test('rejects the same account on both sides on toAccountId', () async {
    final result = await TransferCash(repository)(
      TransferCashParams(
        draft: sampleTransferDraft(to: bankAccountId),
        key: key,
      ),
    );

    final failure = result.getLeft().toNullable()! as ValidationFailure;
    expect(failure.fields['toAccountId'], ['Choose two different accounts.']);
    verifyNever(
      () => repository.transfer(
        draft: any(named: 'draft'),
        key: any(named: 'key'),
      ),
    );
  });
}
