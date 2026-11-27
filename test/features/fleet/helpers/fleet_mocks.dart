import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/app/theme/app_theme.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_lookup_option.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_report.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_ledger.dart';
import 'package:heavens_architecture/features/fleet/domain/repositories/fleet_lookup_repository.dart';
import 'package:heavens_architecture/features/fleet/domain/repositories/fleet_repository.dart';
import 'package:heavens_architecture/features/fleet/presentation/fleet_routes.dart';
import 'package:heavens_architecture/features/fleet/presentation/providers/fleet_providers.dart';
import 'package:mocktail/mocktail.dart';

import '../fixtures/fleet_fixtures.dart';

class MockFleetRepository extends Mock implements FleetRepository {}

class MockFleetLookupRepository extends Mock implements FleetLookupRepository {}

void registerFleetFallbacks() {
  registerFallbackValue(const VehicleListQuery());
  registerFallbackValue(vehicleDraft);
  registerFallbackValue(
    const UpdateVehicleParams(vehicleId: vehicleId, draft: vehicleDraft),
  );
  registerFallbackValue(const VehicleLedgerQuery(vehicleId: vehicleId));
  registerFallbackValue(const FleetPeriod());
  registerFallbackValue(
    RecordVehicleTransactionParams(vehicleId: vehicleId, draft: expenseDraft),
  );
  registerFallbackValue(
    CorrectVehicleTransactionParams(
      vehicleId: vehicleId,
      transactionId: 't',
      draft: expenseDraft,
    ),
  );
  registerFallbackValue(
    const VoidVehicleTransactionParams(
      vehicleId: vehicleId,
      transactionId: 't',
    ),
  );
}

/// Answers every read with the fixtures, so a test only stubs what it checks.
void stubFleetReads(
  MockFleetRepository repository, {
  MockFleetLookupRepository? lookup,
}) {
  when(() => repository.getVehicles(any())).thenAnswer(
    (_) async => Right<Failure, Paged<Vehicle>>(vehiclePage()),
  );
  when(
    () => repository.getVehicle(any()),
  ).thenAnswer((_) async => Right<Failure, Vehicle>(tata));
  when(
    () => repository.getVehicleLedger(any()),
  ).thenAnswer((_) async => Right<Failure, VehicleLedger>(tataLedger));
  when(
    () => repository.getFleetReport(any()),
  ).thenAnswer((_) async => Right<Failure, FleetReport>(fleetReport));
  if (lookup != null) {
    when(() => lookup.getProjectOptions()).thenAnswer(
      (_) async => const Right<Failure, List<FleetLookupOption>>([
        projectOption,
      ]),
    );
    when(() => lookup.getCashAccountOptions()).thenAnswer(
      (_) async => const Right<Failure, List<FleetLookupOption>>([cashOption]),
    );
  }
}

/// Pumps the real fleet routes in a router, plus a stand-in project
/// workspace so handoffs can be followed.
Future<GoRouter> pumpFleetRoutes(
  WidgetTester tester, {
  required String location,
  required MockFleetRepository repository,
  MockFleetLookupRepository? lookup,
  UserRole? role = UserRole.owner,
  Size size = const Size(1280, 900),
  List<Override> overrides = const [],
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  final router = GoRouter(
    initialLocation: location,
    routes: [
      ...fleetRoutes(),
      GoRoute(
        path: AppRoutes.projectWorkspace,
        name: AppRoutes.projectWorkspaceName,
        builder: (context, state) => Text(
          'Workspace ${state.pathParameters[RouteParams.projectId]}',
        ),
      ),
      GoRoute(
        path: AppRoutes.fileViewer,
        name: AppRoutes.fileViewerName,
        builder: (context, state) => Text('File ${state.uri}'),
      ),
    ],
  );
  addTearDown(router.dispose);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        fleetRepositoryProvider.overrideWithValue(repository),
        if (lookup != null)
          fleetLookupRepositoryProvider.overrideWithValue(lookup),
        currentUserRoleProvider.overrideWithValue(role),
        ...overrides,
      ],
      child: MaterialApp.router(
        theme: AppTheme.light(),
        routerConfig: router,
        builder: (context, child) => Scaffold(body: child),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return router;
}

/// The current location, including the query.
String fleetLocationOf(GoRouter router) =>
    router.routerDelegate.currentConfiguration.uri.toString();
