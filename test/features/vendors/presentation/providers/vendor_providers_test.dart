import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_draft.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger_period.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_list_query.dart';
import 'package:heavens_architecture/features/vendors/domain/repositories/vendors_repository.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/archive_vendor_controller.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendor_access.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendor_directory_controller.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendor_editor_controller.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendor_read_providers.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendors_providers.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/vendor_fixtures.dart';

class _MockRepository extends Mock implements VendorsRepository {}

void main() {
  late _MockRepository repository;
  final draft = VendorDraft(name: 'Bright', openingBalance: Decimal.zero);
  const notFound = Failure.notFound(message: 'Vendor not found');

  setUpAll(() {
    registerFallbackValue(const VendorListQuery());
    registerFallbackValue(const VendorLedgerPeriod());
    registerFallbackValue(draft);
  });

  setUp(() {
    repository = _MockRepository();
    when(
      () => repository.getVendors(any()),
    ).thenAnswer((_) async => Right(pagedVendors()));
    when(
      () => repository.getVendor(any()),
    ).thenAnswer((_) async => Right(sampleVendor()));
  });

  ProviderContainer container({UserRole? role}) => ProviderContainer.test(
    overrides: [
      vendorsRepositoryProvider.overrideWithValue(repository),
      currentUserRoleProvider.overrideWithValue(role),
    ],
  );

  group('vendorDirectory', () {
    test('loads a page of vendors for the archive filter', () async {
      final c = container();

      final page = await c.read(
        vendorDirectoryProvider(includeArchived: true).future,
      );

      expect(page.items.single.id, vendorId);
      final query =
          verify(() => repository.getVendors(captureAny())).captured.single
              as VendorListQuery;
      expect(query.includeArchived, isTrue);
      expect(query.page.page, 1);
    });

    test('surfaces the failure as the error', () async {
      when(
        () => repository.getVendors(any()),
      ).thenAnswer((_) async => const Left(notFound));
      final c = container();

      await expectLater(
        c.read(vendorDirectoryProvider(includeArchived: false).future),
        throwsA(notFound),
      );
    });

    test('setPage requests that page', () async {
      final c = container()
        ..listen(vendorDirectoryProvider(includeArchived: false), (_, _) {});
      await c.read(vendorDirectoryProvider(includeArchived: false).future);

      c.read(vendorDirectoryQueryControllerProvider.notifier).setPage(3);
      await c.read(vendorDirectoryProvider(includeArchived: false).future);

      final queries = verify(
        () => repository.getVendors(captureAny()),
      ).captured.cast<VendorListQuery>();
      expect(queries.last.page.page, 3);
    });
  });

  // testWidgets runs in a fake-async zone, so the debounce timer is driven by
  // tester.pump instead of real time.
  testWidgets('setSearch waits for typing to pause and resets the page', (
    tester,
  ) async {
    final c = container()
      ..listen(vendorDirectoryQueryControllerProvider, (_, _) {});
    c.read(vendorDirectoryQueryControllerProvider.notifier)
      ..setPage(2)
      ..setSearch('Br')
      ..setSearch(' Bright ');

    await tester.pump(const Duration(milliseconds: 299));
    expect(c.read(vendorDirectoryQueryControllerProvider).search, '');

    await tester.pump(const Duration(milliseconds: 1));
    expect(
      c.read(vendorDirectoryQueryControllerProvider),
      const VendorDirectoryQuery(search: 'Bright'),
    );
  });

  group('canManageVendors', () {
    for (final (role, expected) in [
      (UserRole.owner, true),
      (UserRole.administrator, true),
      (UserRole.siteSupervisor, false),
      (UserRole.viewer, false),
      (UserRole.unknown, false),
      (null, false),
    ]) {
      test('is $expected for $role', () {
        expect(container(role: role).read(canManageVendorsProvider), expected);
      });
    }
  });

  group('read providers', () {
    test('vendorDetail loads the vendor', () async {
      final vendor = await container().read(
        vendorDetailProvider(vendorId).future,
      );

      expect(vendor, sampleVendor());
    });

    test('vendorLedger passes the period', () async {
      final period = VendorLedgerPeriod(from: DateTime.utc(2026, 9));
      when(
        () => repository.getVendorLedger(any(), any()),
      ).thenAnswer((_) async => Right(sampleLedger()));

      await container().read(vendorLedgerProvider(vendorId, period).future);

      verify(() => repository.getVendorLedger(vendorId, period)).called(1);
    });

    test(
      'vendorOpeningAlreadyCorrected reads the all-dates statement',
      () async {
        when(() => repository.getVendorLedger(any(), any())).thenAnswer(
          (_) async => Right(sampleLedger(entries: correctedOpeningEntries())),
        );

        final corrected = await container().read(
          vendorOpeningAlreadyCorrectedProvider(vendorId).future,
        );

        expect(corrected, isTrue);
        verify(
          () =>
              repository.getVendorLedger(vendorId, const VendorLedgerPeriod()),
        ).called(1);
      },
    );

    test(
      'vendorOpeningAlreadyCorrected is false before a correction',
      () async {
        when(() => repository.getVendorLedger(any(), any())).thenAnswer(
          (_) async => Right(sampleLedger(entries: [openingEntry()])),
        );

        final corrected = await container().read(
          vendorOpeningAlreadyCorrectedProvider(vendorId).future,
        );

        expect(corrected, isFalse);
      },
    );

    test('vendorOpeningAlreadyCorrected surfaces the ledger failure', () async {
      const forbidden = Failure.forbidden(message: 'Forbidden');
      when(
        () => repository.getVendorLedger(any(), any()),
      ).thenAnswer((_) async => const Left(forbidden));

      await expectLater(
        container().read(
          vendorOpeningAlreadyCorrectedProvider(vendorId).future,
        ),
        throwsA(forbidden),
      );
    });

    test('vendorPayments surfaces forbidden', () async {
      const forbidden = Failure.forbidden(message: 'Forbidden');
      when(
        () => repository.getVendorPayments(any()),
      ).thenAnswer((_) async => const Left(forbidden));

      await expectLater(
        container().read(vendorPaymentsProvider(vendorId).future),
        throwsA(forbidden),
      );
    });
  });

  group('VendorEditorController', () {
    test('create succeeds and refreshes the directory', () async {
      when(
        () => repository.createVendor(any()),
      ).thenAnswer((_) async => Right(sampleVendor()));
      final c = container()
        ..listen(vendorDirectoryProvider(includeArchived: false), (_, _) {})
        ..listen(vendorEditorControllerProvider, (_, _) {});
      await c.read(vendorDirectoryProvider(includeArchived: false).future);

      await c.read(vendorEditorControllerProvider.notifier).create(draft);
      await c.read(vendorDirectoryProvider(includeArchived: false).future);

      expect(c.read(vendorEditorControllerProvider).value, sampleVendor());
      verify(() => repository.getVendors(any())).called(2);
    });

    test('create keeps the failure as state', () async {
      const duplicate = Failure.conflict(
        message: "A vendor named 'Bright' already exists.",
        code: 'DUPLICATE_RECORD',
      );
      when(
        () => repository.createVendor(any()),
      ).thenAnswer((_) async => const Left(duplicate));
      final c = container()..listen(vendorEditorControllerProvider, (_, _) {});

      await c.read(vendorEditorControllerProvider.notifier).create(draft);

      expect(c.read(vendorEditorControllerProvider).error, duplicate);
    });

    test('reports loading while saving', () async {
      when(
        () => repository.updateVendor(any(), any()),
      ).thenAnswer((_) async => Right(sampleVendor()));
      final c = container();
      final states = <AsyncValue<Object?>>[];
      c.listen(
        vendorEditorControllerProvider,
        (_, next) => states.add(next),
      );

      await c
          .read(vendorEditorControllerProvider.notifier)
          .update(sampleVendor(), draft);

      expect(states.first.isLoading, isTrue);
      expect(states.last.value, sampleVendor());
    });

    test('update on an archived vendor refreshes the vendor', () async {
      when(() => repository.updateVendor(any(), any())).thenAnswer(
        (_) async => const Left(
          Failure.invalidState(message: 'An archived vendor cannot be edited.'),
        ),
      );
      final c = container()
        ..listen(vendorDetailProvider(vendorId), (_, _) {})
        ..listen(vendorEditorControllerProvider, (_, _) {});
      await c.read(vendorDetailProvider(vendorId).future);

      await c
          .read(vendorEditorControllerProvider.notifier)
          .update(sampleVendor(), draft);
      await c.read(vendorDetailProvider(vendorId).future);

      expect(
        c.read(vendorEditorControllerProvider).error,
        isA<InvalidStateFailure>(),
      );
      verify(() => repository.getVendor(vendorId)).called(2);
    });
  });

  group('ArchiveVendorController', () {
    test('archive succeeds and refreshes the vendor', () async {
      when(
        () => repository.archiveVendor(any()),
      ).thenAnswer((_) async => const Right(unit));
      final c = container()
        ..listen(vendorDetailProvider(vendorId), (_, _) {})
        ..listen(archiveVendorControllerProvider, (_, _) {});
      await c.read(vendorDetailProvider(vendorId).future);

      await c.read(archiveVendorControllerProvider.notifier).archive(vendorId);
      await c.read(vendorDetailProvider(vendorId).future);

      expect(c.read(archiveVendorControllerProvider).value, isTrue);
      verify(() => repository.getVendor(vendorId)).called(2);
    });

    test('archive failure is kept as state', () async {
      const forbidden = Failure.forbidden(message: 'Forbidden');
      when(
        () => repository.archiveVendor(any()),
      ).thenAnswer((_) async => const Left(forbidden));
      final c = container()..listen(archiveVendorControllerProvider, (_, _) {});

      await c.read(archiveVendorControllerProvider.notifier).archive(vendorId);

      expect(c.read(archiveVendorControllerProvider).error, forbidden);
    });
  });
}
