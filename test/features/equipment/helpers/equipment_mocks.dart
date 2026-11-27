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
import 'package:heavens_architecture/features/equipment/domain/entities/asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_enums.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_lookup_option.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_params.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/overhead_period_total.dart';
import 'package:heavens_architecture/features/equipment/domain/repositories/equipment_lookup_repository.dart';
import 'package:heavens_architecture/features/equipment/domain/repositories/equipment_repository.dart';
import 'package:heavens_architecture/features/equipment/presentation/equipment_routes.dart';
import 'package:heavens_architecture/features/equipment/presentation/providers/equipment_providers.dart';
import 'package:mocktail/mocktail.dart';

import '../fixtures/equipment_fixtures.dart';

class MockEquipmentRepository extends Mock implements EquipmentRepository {}

class MockEquipmentLookupRepository extends Mock
    implements EquipmentLookupRepository {}

void registerEquipmentFallbacks() {
  registerFallbackValue(const AssetExpenseListQuery());
  registerFallbackValue(CreateAssetExpenseParams(draft: overheadDraft));
  registerFallbackValue(
    CorrectAssetExpenseParams(expenseId: overheadId, draft: overheadDraft),
  );
  registerFallbackValue(const VoidAssetExpenseParams(expenseId: overheadId));
}

/// Answers every read with the fixtures: the list by kind, and one record by
/// id.
void stubEquipmentReads(
  MockEquipmentRepository repository, {
  MockEquipmentLookupRepository? lookup,
}) {
  when(() => repository.getAssetExpenses(any())).thenAnswer((invocation) async {
    final query =
        invocation.positionalArguments.single as AssetExpenseListQuery;
    final items = switch (query.kind) {
      AssetExpenseKind.asset => [mixer],
      AssetExpenseKind.overhead => [overhead],
      AssetExpenseKind.siteExpense => [siteExpense],
      _ => [mixer, overhead, siteExpense],
    };
    return Right<Failure, Paged<AssetExpense>>(pageOf(items));
  });
  when(() => repository.getAssetExpense(any())).thenAnswer((invocation) async {
    final id = invocation.positionalArguments.single as String;
    final record = [mixer, overhead, siteExpense].firstWhere(
      (r) => r.id == id,
      orElse: () => overhead,
    );
    return Right<Failure, AssetExpense>(record);
  });
  when(repository.getMonthToDateOverheads).thenAnswer(
    (_) async => Right<Failure, OverheadPeriodTotal>(overheadTotal),
  );
  if (lookup != null) stubEquipmentLookups(lookup);
}

void stubEquipmentLookups(MockEquipmentLookupRepository lookup) {
  Future<Either<Failure, List<EquipmentLookupOption>>> answer(
    EquipmentLookupOption option,
  ) async => Right([option]);
  when(lookup.getProjectOptions).thenAnswer((_) => answer(projectOption));
  when(lookup.getVehicleOptions).thenAnswer((_) => answer(vehicleOption));
  when(lookup.getVendorOptions).thenAnswer((_) => answer(vendorOption));
  when(lookup.getCashAccountOptions).thenAnswer((_) => answer(cashOption));
}

/// Pumps the real equipment routes in a router, plus a stand-in project
/// workspace so handoffs can be followed.
Future<GoRouter> pumpEquipmentRoutes(
  WidgetTester tester, {
  required String location,
  required MockEquipmentRepository repository,
  required MockEquipmentLookupRepository lookup,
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
      ...equipmentRoutes(),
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
        equipmentRepositoryProvider.overrideWithValue(repository),
        equipmentLookupRepositoryProvider.overrideWithValue(lookup),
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
String equipmentLocationOf(GoRouter router) =>
    router.routerDelegate.currentConfiguration.uri.toString();
