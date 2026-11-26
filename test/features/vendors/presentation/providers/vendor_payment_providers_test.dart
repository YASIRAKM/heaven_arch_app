import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_draft.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_list_query.dart';
import 'package:heavens_architecture/features/vendors/domain/repositories/vendor_cash_accounts_repository.dart';
import 'package:heavens_architecture/features/vendors/domain/repositories/vendors_repository.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/record_vendor_payment_controller.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendor_directory_controller.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendor_editor_controller.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendor_read_providers.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendors_providers.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/vendor_fixtures.dart';

class _MockRepository extends Mock implements VendorsRepository {}

class _MockAccounts extends Mock implements VendorCashAccountsRepository {}

void main() {
  late _MockRepository repository;
  late _MockAccounts accounts;
  final key = IdempotencyKey('key-1');

  setUpAll(() {
    registerFallbackValue(samplePaymentDraft());
    registerFallbackValue(IdempotencyKey('fallback'));
    registerFallbackValue(const VendorListQuery());
    registerFallbackValue(VendorDraft(name: 'x', openingBalance: Decimal.zero));
  });

  setUp(() {
    repository = _MockRepository();
    accounts = _MockAccounts();
    when(
      () => repository.getVendor(any()),
    ).thenAnswer((_) async => Right(sampleVendor()));
    when(
      () => repository.getVendors(any()),
    ).thenAnswer((_) async => Right(pagedVendors()));
    when(
      () => repository.getVendorPayments(any()),
    ).thenAnswer((_) async => Right([samplePayment()]));
  });

  ProviderContainer container() => ProviderContainer.test(
    overrides: [
      vendorsRepositoryProvider.overrideWithValue(repository),
      vendorCashAccountsRepositoryProvider.overrideWithValue(accounts),
      currentUserRoleProvider.overrideWithValue(UserRole.owner),
    ],
  );

  group('RecordVendorPaymentController', () {
    test(
      'reports loading then the payment and bumps the ledger revision',
      () async {
        when(
          () => repository.recordVendorPayment(any(), any(), any()),
        ).thenAnswer((_) async => Right(samplePayment()));
        final c = container();
        final states = <AsyncValue<Object?>>[];
        c.listen(
          recordVendorPaymentControllerProvider,
          (_, next) => states.add(next),
        );
        final before = c.read(ledgerRevisionProvider);

        await c
            .read(recordVendorPaymentControllerProvider.notifier)
            .record(vendorId: vendorId, draft: samplePaymentDraft(), key: key);

        expect(states.first.isLoading, isTrue);
        expect(states.last.value, samplePayment());
        expect(c.read(ledgerRevisionProvider), before + 1);
        verify(
          () => repository.recordVendorPayment(
            vendorId,
            samplePaymentDraft(),
            key,
          ),
        ).called(1);
      },
    );

    test('reloads the payments, the vendor and the directory', () async {
      when(
        () => repository.recordVendorPayment(any(), any(), any()),
      ).thenAnswer((_) async => Right(samplePayment()));
      final c = container()
        ..listen(vendorPaymentsProvider(vendorId), (_, _) {})
        ..listen(vendorDetailProvider(vendorId), (_, _) {})
        ..listen(vendorDirectoryProvider(includeArchived: false), (_, _) {})
        ..listen(recordVendorPaymentControllerProvider, (_, _) {});
      await c.read(vendorPaymentsProvider(vendorId).future);
      await c.read(vendorDetailProvider(vendorId).future);
      await c.read(vendorDirectoryProvider(includeArchived: false).future);

      await c
          .read(recordVendorPaymentControllerProvider.notifier)
          .record(vendorId: vendorId, draft: samplePaymentDraft(), key: key);
      await c.read(vendorPaymentsProvider(vendorId).future);
      await c.read(vendorDetailProvider(vendorId).future);
      await c.read(vendorDirectoryProvider(includeArchived: false).future);

      verify(() => repository.getVendorPayments(vendorId)).called(2);
      verify(() => repository.getVendor(vendorId)).called(2);
      verify(() => repository.getVendors(any())).called(2);
    });

    test('keeps the failure and does not bump the revision', () async {
      const noAccount = Failure.businessRule(
        message: 'No cash or bank account exists.',
        code: 'BUSINESS_RULE_VIOLATION',
      );
      when(
        () => repository.recordVendorPayment(any(), any(), any()),
      ).thenAnswer((_) async => const Left(noAccount));
      final c = container()
        ..listen(recordVendorPaymentControllerProvider, (_, _) {});

      await c
          .read(recordVendorPaymentControllerProvider.notifier)
          .record(vendorId: vendorId, draft: samplePaymentDraft(), key: key);

      expect(c.read(recordVendorPaymentControllerProvider).error, noAccount);
      expect(c.read(ledgerRevisionProvider), 0);
    });

    test('reset returns to idle', () async {
      when(
        () => repository.recordVendorPayment(any(), any(), any()),
      ).thenAnswer((_) async => Right(samplePayment()));
      final c = container()
        ..listen(recordVendorPaymentControllerProvider, (_, _) {});
      final notifier = c.read(recordVendorPaymentControllerProvider.notifier);
      await notifier.record(
        vendorId: vendorId,
        draft: samplePaymentDraft(),
        key: key,
      );

      notifier.reset();

      expect(c.read(recordVendorPaymentControllerProvider).value, isNull);
    });
  });

  group('vendorCashAccounts', () {
    test('loads the active accounts', () async {
      final active = sampleCashAccount();
      when(() => accounts.getCashAccounts()).thenAnswer(
        (_) async =>
            Right([active, sampleCashAccount(id: 'x', isActive: false)]),
      );
      final c = container();

      final result = await c.read(vendorCashAccountsProvider.future);

      expect(result, [active]);
    });

    test('surfaces the failure as the error', () async {
      const forbidden = Failure.forbidden(message: 'Forbidden');
      when(
        () => accounts.getCashAccounts(),
      ).thenAnswer((_) async => const Left(forbidden));
      final c = container();

      await expectLater(
        c.read(vendorCashAccountsProvider.future),
        throwsA(forbidden),
      );
    });
  });

  group('VendorEditorController ledger revision', () {
    test('creating with an opening balance bumps the revision', () async {
      when(
        () => repository.createVendor(any()),
      ).thenAnswer((_) async => Right(sampleVendor()));
      final c = container()..listen(vendorEditorControllerProvider, (_, _) {});

      await c
          .read(vendorEditorControllerProvider.notifier)
          .create(
            VendorDraft(name: 'Bright', openingBalance: Decimal.parse('5000')),
          );

      expect(c.read(ledgerRevisionProvider), 1);
    });

    test('creating with a zero balance does not bump the revision', () async {
      when(() => repository.createVendor(any())).thenAnswer(
        (_) async =>
            Right(sampleVendor().copyWith(openingBalance: Decimal.zero)),
      );
      final c = container()..listen(vendorEditorControllerProvider, (_, _) {});

      await c
          .read(vendorEditorControllerProvider.notifier)
          .create(VendorDraft(name: 'Bright', openingBalance: Decimal.zero));

      expect(c.read(ledgerRevisionProvider), 0);
    });

    test(
      'an edit that corrects the opening balance bumps the revision',
      () async {
        final corrected = sampleVendor().copyWith(
          openingBalance: Decimal.parse('6000'),
        );
        when(
          () => repository.updateVendor(any(), any()),
        ).thenAnswer((_) async => Right(corrected));
        final c = container()
          ..listen(vendorEditorControllerProvider, (_, _) {});

        await c
            .read(vendorEditorControllerProvider.notifier)
            .update(
              sampleVendor(),
              VendorDraft(
                name: 'Bright',
                openingBalance: Decimal.parse('6000'),
              ),
            );

        expect(c.read(ledgerRevisionProvider), 1);
      },
    );

    test('a profile-only edit does not bump the revision', () async {
      when(
        () => repository.updateVendor(any(), any()),
      ).thenAnswer((_) async => Right(sampleVendor()));
      final c = container()..listen(vendorEditorControllerProvider, (_, _) {});

      await c
          .read(vendorEditorControllerProvider.notifier)
          .update(
            sampleVendor(),
            VendorDraft(
              name: 'Bright',
              openingBalance: Decimal.parse('5000'),
              openingBalanceDate: DateTime.utc(2026, 9, 30),
            ),
          );

      expect(c.read(ledgerRevisionProvider), 0);
    });
  });
}
