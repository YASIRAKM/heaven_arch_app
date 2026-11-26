import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cash_account.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_inputs.dart';
import 'package:heavens_architecture/features/cashbook/presentation/providers/cashbook_mutations.dart';
import 'package:heavens_architecture/features/cashbook/presentation/providers/cashbook_providers.dart';
import 'package:heavens_architecture/features/cashbook/presentation/providers/cashbook_queries.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/cashbook_domain_fixtures.dart';
import '../../helpers/cashbook_mocks.dart';

void main() {
  late MockCashbookRepository cashbook;
  late MockCashAccountsRepository accounts;
  late ProviderContainer container;
  final key = IdempotencyKey('intent-1');
  const period = CashbookPeriod();

  setUpAll(() {
    registerFallbackValue(sampleEntryDraft());
    registerFallbackValue(sampleTransferDraft());
    registerFallbackValue(sampleAccountDraft());
    registerFallbackValue(period);
    registerFallbackValue(key);
  });

  setUp(() {
    cashbook = MockCashbookRepository();
    accounts = MockCashAccountsRepository();
    container = ProviderContainer.test(
      overrides: [
        cashbookRepositoryProvider.overrideWithValue(cashbook),
        cashbookAccountsRepositoryProvider.overrideWithValue(accounts),
      ],
    );
  });

  group('cashbookProvider', () {
    test('goes loading then data', () async {
      when(
        () => cashbook.getCashbook(period),
      ).thenAnswer((_) async => Right<Failure, Cashbook>(sampleCashbook()));

      final sub = container.listen(cashbookProvider(period), (_, _) {});
      expect(sub.read().isLoading, isTrue);

      expect(
        await container.read(cashbookProvider(period).future),
        sampleCashbook(),
      );
    });

    test(
      'goes loading then error with the Failure, without retrying',
      () async {
        const failure = Failure.forbidden(message: 'Forbidden');
        when(
          () => cashbook.getCashbook(period),
        ).thenAnswer((_) async => const Left<Failure, Cashbook>(failure));

        final sub = container.listen(cashbookProvider(period), (_, _) {});
        await expectLater(
          container.read(cashbookProvider(period).future),
          throwsA(failure),
        );

        expect(sub.read().error, failure);
        verify(() => cashbook.getCashbook(period)).called(1);
      },
    );
  });

  group('CashEntryController', () {
    test('posts, then reloads the cashbook and balances', () async {
      var bookLoads = 0;
      var accountLoads = 0;
      when(() => cashbook.getCashbook(period)).thenAnswer((_) async {
        bookLoads++;
        return Right<Failure, Cashbook>(sampleCashbook());
      });
      when(accounts.listAccounts).thenAnswer((_) async {
        accountLoads++;
        return Right<Failure, List<CashAccount>>([sampleCashAccount()]);
      });
      when(
        () => cashbook.addManualEntry(draft: sampleEntryDraft(), key: key),
      ).thenAnswer((_) async => Right<Failure, CashbookEntry>(sampleEntry()));
      container
        ..listen(cashbookProvider(period), (_, _) {})
        ..listen(cashbookAccountsProvider, (_, _) {});
      await container.read(cashbookProvider(period).future);
      await container.read(cashbookAccountsProvider.future);

      final states = <AsyncValue<CashbookEntry?>>[];
      container.listen(
        cashEntryControllerProvider,
        (_, next) => states.add(next),
      );
      await container
          .read(cashEntryControllerProvider.notifier)
          .submit(draft: sampleEntryDraft(), key: key);
      await container.read(cashbookProvider(period).future);
      await container.read(cashbookAccountsProvider.future);

      expect(states.first.isLoading, isTrue);
      expect(states.last.value, sampleEntry());
      expect(bookLoads, 2);
      expect(accountLoads, 2);
    });

    test('reports the failure and does not reload', () async {
      const failure = Failure.invalidState(
        message: 'Project is closed.',
        code: 'PROJECT_CLOSED',
      );
      when(
        () => cashbook.addManualEntry(draft: sampleEntryDraft(), key: key),
      ).thenAnswer((_) async => const Left<Failure, CashbookEntry>(failure));
      container.listen(cashEntryControllerProvider, (_, _) {});

      await container
          .read(cashEntryControllerProvider.notifier)
          .submit(draft: sampleEntryDraft(), key: key);

      expect(container.read(cashEntryControllerProvider).error, failure);
      verifyNever(() => cashbook.getCashbook(any()));
    });
  });

  test('CashTransferController reports both posted entries', () async {
    when(
      () => cashbook.transfer(draft: sampleTransferDraft(), key: key),
    ).thenAnswer(
      (_) async => Right<Failure, List<CashbookEntry>>([
        sampleEntry(),
        sampleEntry(id: 'in'),
      ]),
    );
    container.listen(cashTransferControllerProvider, (_, _) {});

    await container
        .read(cashTransferControllerProvider.notifier)
        .submit(draft: sampleTransferDraft(), key: key);

    expect(container.read(cashTransferControllerProvider).value, hasLength(2));
  });

  test('CashReconcileController reports the updated count', () async {
    when(
      () => cashbook.reconcile(entryIds: [transferEntryId], reconciled: true),
    ).thenAnswer((_) async => const Right<Failure, int>(1));
    container.listen(cashReconcileControllerProvider, (_, _) {});

    await container
        .read(cashReconcileControllerProvider.notifier)
        .reconcile(entryIds: [transferEntryId], reconciled: true);

    expect(container.read(cashReconcileControllerProvider).value, 1);
  });

  group('CashAccountFormController', () {
    test('creates when no account id is given', () async {
      when(
        () => accounts.createAccount(sampleAccountDraft()),
      ).thenAnswer(
        (_) async => Right<Failure, CashAccount>(sampleCashAccount()),
      );
      container.listen(cashAccountFormControllerProvider, (_, _) {});

      await container
          .read(cashAccountFormControllerProvider.notifier)
          .save(draft: sampleAccountDraft());

      expect(
        container.read(cashAccountFormControllerProvider).value,
        sampleCashAccount(),
      );
    });

    test('updates the given account and reports a duplicate name', () async {
      const failure = Failure.conflict(
        message: 'Duplicate',
        code: 'DUPLICATE_RECORD',
      );
      when(
        () => accounts.updateAccount(
          accountId: bankAccountId,
          draft: sampleAccountDraft(),
        ),
      ).thenAnswer((_) async => const Left<Failure, CashAccount>(failure));
      container.listen(cashAccountFormControllerProvider, (_, _) {});

      await container
          .read(cashAccountFormControllerProvider.notifier)
          .save(draft: sampleAccountDraft(), accountId: bankAccountId);

      expect(container.read(cashAccountFormControllerProvider).error, failure);
    });
  });
}
