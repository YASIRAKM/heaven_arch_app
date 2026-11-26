import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/settlement/presentation/pages/settlement_detail_page.dart';
import 'package:heavens_architecture/features/settlement/presentation/pages/settlement_page.dart';

/// Routes owned by the settlement module. `app_router.dart` mounts them in their
/// destination's branch; this module edits only this file, taking every path
/// and name from `AppRoutes` (see `docs/features/foundation/f11-shell.md`).
///
/// `/money/settlement` lists projects or, with `?projectId=`, shows one
/// project's reconciliation; saved settlements open at
/// `/money/settlement/:settlementId`.
List<RouteBase> settlementRoutes() => [
  GoRoute(
    path: AppRoutes.settlement,
    name: AppRoutes.settlementName,
    builder: (context, state) => SettlementPage(uri: state.uri),
    routes: [
      GoRoute(
        path: AppRoutes.settlementDetailSegment,
        name: AppRoutes.settlementDetailName,
        builder: (context, state) => SettlementDetailPage(
          settlementId: state.pathParameters[RouteParams.settlementId] ?? '',
          uri: state.uri,
        ),
      ),
    ],
  ),
];
