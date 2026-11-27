import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_enums.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_lookup_option.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_report.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_ledger.dart';
import 'package:heavens_architecture/features/fleet/presentation/providers/vehicle_detail_controllers.dart';
import 'package:heavens_architecture/features/fleet/presentation/widgets/vehicle_detail_view.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/fleet_fixtures.dart';
import '../../helpers/fleet_mocks.dart';

void main() {
  late MockFleetRepository repository;
  late MockFleetLookupRepository lookup;

  setUpAll(registerFleetFallbacks);

  setUp(() {
    repository = MockFleetRepository();
    lookup = MockFleetLookupRepository();
    stubFleetReads(repository, lookup: lookup);
  });

  group('FleetPage', () {
    // Tall enough that both vehicles are built in the lazy list at 400 wide.
    for (final size in const [Size(400, 2400), Size(1280, 900)]) {
      testWidgets('shows the register at ${size.width.toInt()} wide', (
        tester,
      ) async {
        await pumpFleetRoutes(
          tester,
          location: '/operations/fleet',
          repository: repository,
          lookup: lookup,
          size: size,
        );

        expect(find.text('Fleet & vehicles'), findsWidgets);
        expect(find.text('Vehicle register'), findsWidgets);
        expect(find.text('Tata 407'), findsWidgets);
        expect(find.text('JCB 3DX'), findsWidgets);
        expect(find.text('Record trip / cost'), findsWidgets);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('reads the status filter and period from the URL', (
      tester,
    ) async {
      await pumpFleetRoutes(
        tester,
        location:
            '/operations/fleet?status=inactive&from=2026-10-01&to=2026-10-31',
        repository: repository,
        lookup: lookup,
      );

      final queries = verify(
        () => repository.getVehicles(captureAny()),
      ).captured.cast<VehicleListQuery>();
      expect(
        queries.any((q) => q.status == VehicleStatus.inactive),
        isTrue,
      );
      final period =
          verify(() => repository.getFleetReport(captureAny())).captured.last
              as FleetPeriod;
      expect(period.from, DateTime.utc(2026, 10));
      expect(period.to, DateTime.utc(2026, 10, 31));
    });

    testWidgets('choosing a status puts it in the URL', (tester) async {
      final router = await pumpFleetRoutes(
        tester,
        location: '/operations/fleet',
        repository: repository,
        lookup: lookup,
      );

      await tester.tap(find.text('Inactive'));
      await tester.pumpAndSettle();

      expect(fleetLocationOf(router), '/operations/fleet?status=inactive');
    });

    testWidgets('opening a vehicle goes to its detail route', (tester) async {
      final router = await pumpFleetRoutes(
        tester,
        location: '/operations/fleet',
        repository: repository,
        lookup: lookup,
      );

      await tester.tap(find.text('View vehicle').first);
      await tester.pumpAndSettle();

      expect(
        fleetLocationOf(router),
        startsWith('/operations/fleet/$vehicleId'),
      );
      expect(find.text('Back to fleet'), findsNothing);
    });

    testWidgets('shows the failure with a retry when the register fails', (
      tester,
    ) async {
      when(() => repository.getVehicles(any())).thenAnswer(
        (_) async => const Left<Failure, Paged<Vehicle>>(
          Failure.network(message: 'offline'),
        ),
      );

      await pumpFleetRoutes(
        tester,
        location: '/operations/fleet',
        repository: repository,
        lookup: lookup,
      );

      expect(find.text('No internet connection'), findsWidgets);
      expect(find.text('Try again'), findsWidgets);
    });

    testWidgets('a failed report shows a notice that reloads the totals', (
      tester,
    ) async {
      when(() => repository.getFleetReport(any())).thenAnswer(
        (_) async => const Left<Failure, FleetReport>(
          Failure.rateLimited(message: 'Too many requests'),
        ),
      );

      await pumpFleetRoutes(
        tester,
        location: '/operations/fleet',
        repository: repository,
        lookup: lookup,
      );

      expect(
        find.textContaining('Period totals could not be loaded'),
        findsOneWidget,
      );
      expect(find.text('Tata 407'), findsWidgets);

      when(
        () => repository.getFleetReport(any()),
      ).thenAnswer((_) async => Right<Failure, FleetReport>(fleetReport));
      await tester.tap(find.text('Reload totals'));
      await tester.pumpAndSettle();

      expect(find.text('Reload totals'), findsNothing);
      verify(() => repository.getFleetReport(any())).called(2);
    });

    testWidgets('a failed active count shows its own notice', (tester) async {
      when(() => repository.getVehicles(any())).thenAnswer((invocation) async {
        final query = invocation.positionalArguments.single as VehicleListQuery;
        if (query.page.pageSize == 1) {
          return const Left<Failure, Paged<Vehicle>>(
            Failure.network(message: 'offline'),
          );
        }
        return Right<Failure, Paged<Vehicle>>(vehiclePage());
      });

      await pumpFleetRoutes(
        tester,
        location: '/operations/fleet',
        repository: repository,
        lookup: lookup,
      );

      expect(
        find.textContaining('The active vehicle count could not be loaded'),
        findsOneWidget,
      );
      expect(find.text('Reload count'), findsOneWidget);
    });

    testWidgets('a role that cannot manage fleet gets no working add', (
      tester,
    ) async {
      await pumpFleetRoutes(
        tester,
        location: '/operations/fleet',
        repository: repository,
        role: UserRole.viewer,
      );

      await tester.tap(find.text('Record trip / cost').first);
      await tester.pumpAndSettle();

      expect(find.byType(RecordFormDialog), findsNothing);
    });

    testWidgets('an owner opens the entry form with every field', (
      tester,
    ) async {
      await pumpFleetRoutes(
        tester,
        location: '/operations/fleet',
        repository: repository,
        lookup: lookup,
      );

      await tester.tap(find.text('Record trip / cost').first);
      await tester.pumpAndSettle();

      final dialog = find.byType(RecordFormDialog);
      expect(dialog, findsOneWidget);
      for (final label in ['Entry type', 'Category', 'Amount', 'Vehicle']) {
        expect(
          find.descendant(of: dialog, matching: find.textContaining(label)),
          findsWidgets,
        );
      }
    });
  });

  group('VehicleDetailPage', () {
    for (final size in const [Size(400, 2400), Size(1280, 2400)]) {
      testWidgets('shows the vehicle, totals and entries at '
          '${size.width.toInt()} wide', (tester) async {
        await pumpFleetRoutes(
          tester,
          location: '/operations/fleet/$vehicleId',
          repository: repository,
          lookup: lookup,
          size: size,
        );

        expect(find.text('Tata 407'), findsWidgets);
        expect(find.text('Period summary'), findsOneWidget);
        expect(find.text('2 entries in this period'), findsOneWidget);
        expect(
          find.byWidgetPredicate(
            (w) => w is StatusBadge && w.label == 'Voided',
          ),
          findsOneWidget,
        );
        expect(find.text('Edit vehicle'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('shows not found with a way back', (tester) async {
      when(() => repository.getVehicle(any())).thenAnswer(
        (_) async => const Left<Failure, Vehicle>(
          Failure.notFound(message: 'Vehicle not found'),
        ),
      );

      final router = await pumpFleetRoutes(
        tester,
        location: '/operations/fleet/missing',
        repository: repository,
        lookup: lookup,
      );

      expect(find.text("Not found, or you don't have access."), findsWidgets);
      await tester.tap(find.text('Back to fleet'));
      await tester.pumpAndSettle();
      expect(fleetLocationOf(router), '/operations/fleet');
    });

    testWidgets('a viewer sees no edit, record or entry actions', (
      tester,
    ) async {
      await pumpFleetRoutes(
        tester,
        location: '/operations/fleet/$vehicleId',
        size: const Size(1280, 2400),
        repository: repository,
        role: UserRole.viewer,
      );

      expect(find.text('Edit vehicle'), findsNothing);
      expect(find.byTooltip('Entry actions'), findsNothing);
    });

    testWidgets('the active entry offers void, which asks for a reason', (
      tester,
    ) async {
      await pumpFleetRoutes(
        tester,
        location: '/operations/fleet/$vehicleId',
        size: const Size(1280, 2400),
        repository: repository,
        lookup: lookup,
      );

      // Only the active fuel entry has actions; the voided toll has none.
      expect(find.byTooltip('Entry actions'), findsOneWidget);
      await tester.tap(find.byTooltip('Entry actions'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Void entry'));
      await tester.pumpAndSettle();

      final dialog = find.byType(RecordFormDialog);
      expect(dialog, findsOneWidget);
      expect(
        find.descendant(of: dialog, matching: find.textContaining('Reason')),
        findsWidgets,
      );
    });

    testWidgets('an allocated entry links to its project workspace', (
      tester,
    ) async {
      final router = await pumpFleetRoutes(
        tester,
        location: '/operations/fleet/$vehicleId',
        size: const Size(1280, 2400),
        repository: repository,
        lookup: lookup,
      );

      await tester.tap(find.text('Villa - Whitefield'));
      await tester.pumpAndSettle();

      expect(
        fleetLocationOf(router),
        startsWith('/projects/${projectOption.id}/workspace'),
      );
    });

    testWidgets('a failed refresh keeps the totals but says they are stale', (
      tester,
    ) async {
      await pumpFleetRoutes(
        tester,
        location: '/operations/fleet/$vehicleId',
        size: const Size(1280, 2400),
        repository: repository,
        lookup: lookup,
      );
      when(() => repository.getVehicleLedger(any())).thenAnswer(
        (_) async => const Left<Failure, VehicleLedger>(
          Failure.network(message: 'offline'),
        ),
      );

      ProviderScope.containerOf(
        tester.element(find.byType(VehicleDetailView)),
      ).invalidate(vehicleLedgerControllerProvider);
      await tester.pumpAndSettle();

      expect(
        find.textContaining('The latest figures could not be loaded'),
        findsNWidgets(2),
      );
      expect(find.text('Reload period'), findsOneWidget);
      expect(find.text('2 entries in this period'), findsOneWidget);
    });

    testWidgets('failed project names show a notice in the entries', (
      tester,
    ) async {
      when(() => lookup.getProjectOptions()).thenAnswer(
        (_) async => const Left<Failure, List<FleetLookupOption>>(
          Failure.network(message: 'offline'),
        ),
      );

      await pumpFleetRoutes(
        tester,
        location: '/operations/fleet/$vehicleId',
        size: const Size(1280, 2400),
        repository: repository,
        lookup: lookup,
      );

      expect(
        find.textContaining('Project names could not be loaded'),
        findsOneWidget,
      );
      expect(find.text('Reload project names'), findsOneWidget);
    });

    testWidgets('entry attachment link opens the file viewer with returnTo', (
      tester,
    ) async {
      when(() => repository.getVehicleLedger(any())).thenAnswer(
        (_) async => Right<Failure, VehicleLedger>(
          tataLedger.copyWith(
            transactions: [
              tataLedger.transactions.first.copyWith(attachmentId: 'att-7'),
            ],
          ),
        ),
      );
      final router = await pumpFleetRoutes(
        tester,
        location: '/operations/fleet/$vehicleId',
        size: const Size(1280, 2400),
        repository: repository,
        lookup: lookup,
      );

      await tester.tap(find.text('Open attachment'));
      await tester.pumpAndSettle();

      final uri = Uri.parse(fleetLocationOf(router));
      expect(uri.path, '/files/att-7');
      expect(uri.queryParameters['returnTo'], '/operations/fleet/$vehicleId');
    });
  });
}
