import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_enums.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_transaction.dart';
import 'package:heavens_architecture/features/fleet/presentation/providers/fleet_form_options_controller.dart';
import 'package:heavens_architecture/features/fleet/presentation/providers/fleet_list_controllers.dart';
import 'package:heavens_architecture/features/fleet/presentation/providers/fleet_mutation_controllers.dart';
import 'package:heavens_architecture/features/fleet/presentation/providers/fleet_providers.dart';
import 'package:heavens_architecture/features/fleet/presentation/providers/vehicle_detail_controllers.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/fleet_fixtures.dart';
import '../../helpers/fleet_mocks.dart';

void main() {
  late MockFleetRepository repository;
  late MockFleetLookupRepository lookup;
  late ProviderContainer c;
  const failure = Failure.forbidden(message: 'Owner or Administrator only');
  const ledgerQuery = VehicleLedgerQuery(vehicleId: vehicleId);

  setUpAll(registerFleetFallbacks);

  setUp(() {
    repository = MockFleetRepository();
    lookup = MockFleetLookupRepository();
    stubFleetReads(repository, lookup: lookup);
    c = ProviderContainer.test(
      overrides: [
        fleetRepositoryProvider.overrideWithValue(repository),
        fleetLookupRepositoryProvider.overrideWithValue(lookup),
      ],
    );
  });

  void keepAlive(ProviderListenable<Object?> provider) {
    final sub = c.listen(provider, (_, _) {});
    addTearDown(sub.close);
  }

  group('VehicleListController', () {
    test('goes from loading to the page', () async {
      keepAlive(vehicleListControllerProvider(null));

      expect(c.read(vehicleListControllerProvider(null)).isLoading, isTrue);
      final page = await c.read(vehicleListControllerProvider(null).future);

      expect(page.items, [tata, jcb]);
    });

    test('goes from loading to the failure, without retrying', () async {
      when(
        () => repository.getVehicles(any()),
      ).thenAnswer((_) async => const Left<Failure, Paged<Vehicle>>(failure));
      keepAlive(vehicleListControllerProvider(null));

      await expectLater(
        c.read(vehicleListControllerProvider(null).future),
        throwsA(failure),
      );
      expect(c.read(vehicleListControllerProvider(null)).error, failure);
      verify(() => repository.getVehicles(any())).called(1);
    });

    test('sends the status filter and the page from the query', () async {
      keepAlive(vehicleListControllerProvider(VehicleStatus.active));
      await c.read(vehicleListControllerProvider(VehicleStatus.active).future);

      c
          .read(
            vehicleListQueryControllerProvider(VehicleStatus.active).notifier,
          )
          .goToPage(3);
      await c.read(vehicleListControllerProvider(VehicleStatus.active).future);

      final queries = verify(
        () => repository.getVehicles(captureAny()),
      ).captured.cast<VehicleListQuery>();
      expect(queries.last.status, VehicleStatus.active);
      expect(queries.last.page.page, 3);
    });
  });

  group('VehicleListQueryController', () {
    // testWidgets runs on a fake clock, so the debounce timer is driven by
    // tester.pump instead of real time.
    testWidgets('applies search after the debounce, back on page one', (
      tester,
    ) async {
      final sub = c.listen(vehicleListQueryControllerProvider(null), (_, _) {});
      addTearDown(sub.close);
      c.read(vehicleListQueryControllerProvider(null).notifier)
        ..goToPage(2)
        ..search(' tata ');
      expect(sub.read().search, isNull);

      await tester.pump(VehicleListQueryController.debounce);

      expect(sub.read().search, 'tata');
      expect(sub.read().page, 1);
    });

    testWidgets('clearSearch resets the text at once', (tester) async {
      final sub = c.listen(vehicleListQueryControllerProvider(null), (_, _) {});
      addTearDown(sub.close);
      final notifier = c.read(vehicleListQueryControllerProvider(null).notifier)
        ..search('jcb');
      await tester.pump(VehicleListQueryController.debounce);

      notifier.clearSearch();

      expect(sub.read().search, isNull);
    });
  });

  test('ActiveVehicleCountController reads the active total', () async {
    when(() => repository.getVehicles(any())).thenAnswer(
      (_) async => const Right<Failure, Paged<Vehicle>>(
        Paged(items: [], page: 1, pageSize: 1, totalCount: 12, totalPages: 12),
      ),
    );
    keepAlive(activeVehicleCountControllerProvider);

    final count = await c.read(activeVehicleCountControllerProvider.future);

    expect(count, 12);
    final query =
        verify(() => repository.getVehicles(captureAny())).captured.single
            as VehicleListQuery;
    expect(query.status, VehicleStatus.active);
    expect(query.page.pageSize, 1);
  });

  test('FleetReportController loads the period totals', () async {
    keepAlive(fleetReportControllerProvider(const FleetPeriod()));

    final report = await c.read(
      fleetReportControllerProvider(const FleetPeriod()).future,
    );

    expect(report, fleetReport);
  });

  group('detail controllers', () {
    test('VehicleDetailController loads the vehicle', () async {
      keepAlive(vehicleDetailControllerProvider(vehicleId));

      expect(
        await c.read(vehicleDetailControllerProvider(vehicleId).future),
        tata,
      );
    });

    test('VehicleDetailController reports not found', () async {
      when(() => repository.getVehicle(any())).thenAnswer(
        (_) async => const Left<Failure, Vehicle>(
          Failure.notFound(message: 'Vehicle not found'),
        ),
      );
      keepAlive(vehicleDetailControllerProvider(vehicleId));

      await expectLater(
        c.read(vehicleDetailControllerProvider(vehicleId).future),
        throwsA(isA<NotFoundFailure>()),
      );
    });

    test('VehicleLedgerController loads the ledger', () async {
      keepAlive(vehicleLedgerControllerProvider(ledgerQuery));

      expect(
        await c.read(vehicleLedgerControllerProvider(ledgerQuery).future),
        tataLedger,
      );
    });
  });

  test(
    'FleetFormOptionsController loads vehicles, projects and accounts',
    () async {
      keepAlive(fleetFormOptionsControllerProvider);

      final options = await c.read(fleetFormOptionsControllerProvider.future);

      expect(options.vehicles.map((v) => v.id), [tata.id, jcb.id]);
      expect(options.vehicles.first.detail, 'KA1793039277');
      expect(options.projects, [projectOption]);
      expect(options.cashAccounts, [cashOption]);
    },
  );

  group('mutations', () {
    Future<void> loadScreens() async {
      keepAlive(vehicleListControllerProvider(null));
      keepAlive(fleetReportControllerProvider(const FleetPeriod()));
      keepAlive(vehicleLedgerControllerProvider(ledgerQuery));
      await c.read(vehicleListControllerProvider(null).future);
      await c.read(fleetReportControllerProvider(const FleetPeriod()).future);
      await c.read(vehicleLedgerControllerProvider(ledgerQuery).future);
      clearInteractions(repository);
    }

    Future<void> settle() async {
      await c.read(vehicleListControllerProvider(null).future);
      await c.read(fleetReportControllerProvider(const FleetPeriod()).future);
      await c.read(vehicleLedgerControllerProvider(ledgerQuery).future);
    }

    test(
      'VehicleEditorController creates and refreshes the register',
      () async {
        when(
          () => repository.createVehicle(any()),
        ).thenAnswer((_) async => Right<Failure, Vehicle>(tata));
        await loadScreens();
        keepAlive(vehicleEditorControllerProvider);

        await c
            .read(vehicleEditorControllerProvider.notifier)
            .save(draft: vehicleDraft);
        await settle();

        expect(c.read(vehicleEditorControllerProvider).value, tata);
        verify(() => repository.getVehicles(any())).called(1);
      },
    );

    test('VehicleEditorController updates by id', () async {
      when(
        () => repository.updateVehicle(any()),
      ).thenAnswer((_) async => Right<Failure, Vehicle>(tata));
      keepAlive(vehicleEditorControllerProvider);

      await c
          .read(vehicleEditorControllerProvider.notifier)
          .save(draft: vehicleDraft, vehicleId: vehicleId);

      final params =
          verify(() => repository.updateVehicle(captureAny())).captured.single
              as UpdateVehicleParams;
      expect(params.vehicleId, vehicleId);
    });

    test(
      'VehicleEditorController reports a duplicate and refreshes nothing',
      () async {
        const duplicate = Failure.conflict(
          message: "Vehicle 'KA1793039277' already exists.",
          code: 'DUPLICATE_RECORD',
        );
        when(
          () => repository.createVehicle(any()),
        ).thenAnswer((_) async => const Left<Failure, Vehicle>(duplicate));
        await loadScreens();
        keepAlive(vehicleEditorControllerProvider);

        await c
            .read(vehicleEditorControllerProvider.notifier)
            .save(draft: vehicleDraft);

        expect(c.read(vehicleEditorControllerProvider).error, duplicate);
        verifyNever(() => repository.getVehicles(any()));
      },
    );

    test('a client-side rule failure never reaches the repository', () async {
      keepAlive(vehicleEditorControllerProvider);

      await c
          .read(vehicleEditorControllerProvider.notifier)
          .save(draft: vehicleDraft.copyWith(registrationNumber: ' '));

      expect(
        c.read(vehicleEditorControllerProvider).error,
        isA<ValidationFailure>(),
      );
      verifyNever(() => repository.createVehicle(any()));
    });

    test('recording an entry sends the key and refreshes totals', () async {
      when(() => repository.recordTransaction(any())).thenAnswer(
        (_) async => Right<Failure, VehicleTransaction>(fuelEntry),
      );
      await loadScreens();
      keepAlive(vehicleTransactionEditorControllerProvider);
      final key = IdempotencyKey('intent-1');

      await c
          .read(vehicleTransactionEditorControllerProvider.notifier)
          .record(
            vehicleId: vehicleId,
            draft: expenseDraft,
            idempotencyKey: key,
          );
      await settle();

      final params =
          verify(
                () => repository.recordTransaction(captureAny()),
              ).captured.single
              as RecordVehicleTransactionParams;
      expect(params.idempotencyKey, key);
      expect(
        c.read(vehicleTransactionEditorControllerProvider).value,
        fuelEntry,
      );
      verify(() => repository.getFleetReport(any())).called(1);
      verify(() => repository.getVehicleLedger(any())).called(1);
    });

    test('a retried entry reuses the same key', () async {
      when(() => repository.recordTransaction(any())).thenAnswer(
        (_) async => const Left<Failure, VehicleTransaction>(
          Failure.network(message: 'offline'),
        ),
      );
      keepAlive(vehicleTransactionEditorControllerProvider);
      final key = IdempotencyKey('intent-2');
      final notifier = c.read(
        vehicleTransactionEditorControllerProvider.notifier,
      );

      await notifier.record(
        vehicleId: vehicleId,
        draft: expenseDraft,
        idempotencyKey: key,
      );
      await notifier.record(
        vehicleId: vehicleId,
        draft: expenseDraft,
        idempotencyKey: key,
      );

      final keys = verify(() => repository.recordTransaction(captureAny()))
          .captured
          .cast<RecordVehicleTransactionParams>()
          .map((p) => p.idempotencyKey);
      expect(keys, [key, key]);
      expect(
        c.read(vehicleTransactionEditorControllerProvider).error,
        isA<NetworkFailure>(),
      );
    });

    test('correcting an entry reports a closed project', () async {
      const closed = Failure.invalidState(
        message: 'Project is closed.',
        code: 'PROJECT_CLOSED',
      );
      when(() => repository.correctTransaction(any())).thenAnswer(
        (_) async => const Left<Failure, VehicleTransaction>(closed),
      );
      keepAlive(vehicleTransactionEditorControllerProvider);

      await c
          .read(vehicleTransactionEditorControllerProvider.notifier)
          .correct(
            vehicleId: vehicleId,
            transactionId: fuelEntry.id,
            draft: expenseDraft,
          );

      expect(
        c.read(vehicleTransactionEditorControllerProvider).error,
        closed,
      );
    });

    test('voiding sends the reason and refreshes the ledger', () async {
      when(
        () => repository.voidTransaction(any()),
      ).thenAnswer((_) async => const Right<Failure, void>(null));
      await loadScreens();
      keepAlive(voidVehicleTransactionControllerProvider);

      await c
          .read(voidVehicleTransactionControllerProvider.notifier)
          .voidEntry(
            vehicleId: vehicleId,
            transactionId: fuelEntry.id,
            reason: 'Entered twice',
          );
      await settle();

      final params =
          verify(() => repository.voidTransaction(captureAny())).captured.single
              as VoidVehicleTransactionParams;
      expect(params.reason, 'Entered twice');
      expect(c.read(voidVehicleTransactionControllerProvider).value, isTrue);
      verify(() => repository.getVehicleLedger(any())).called(1);
    });

    test('voiding reports the failure', () async {
      when(() => repository.voidTransaction(any())).thenAnswer(
        (_) async => const Left<Failure, void>(failure),
      );
      keepAlive(voidVehicleTransactionControllerProvider);

      await c
          .read(voidVehicleTransactionControllerProvider.notifier)
          .voidEntry(
            vehicleId: vehicleId,
            transactionId: fuelEntry.id,
            reason: 'x',
          );

      expect(c.read(voidVehicleTransactionControllerProvider).error, failure);
    });
  });
}
