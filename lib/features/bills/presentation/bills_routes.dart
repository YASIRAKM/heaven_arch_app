import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/bills/presentation/pages/bill_detail_page.dart';
import 'package:heavens_architecture/features/bills/presentation/pages/bills_page.dart';

/// Routes owned by the bills module. `app_router.dart` mounts them in their
/// destination's branch; this module edits only this file, taking every path
/// and name from `AppRoutes` (see `docs/features/foundation/f11-shell.md`).
/// The queue keeps its status filter in the query (`BillsQueryKeys`).
List<RouteBase> billsRoutes() => [
  GoRoute(
    path: AppRoutes.bills,
    name: AppRoutes.billsName,
    builder: (context, state) => BillsPage(uri: state.uri),
    routes: [
      GoRoute(
        path: AppRoutes.billDetailSegment,
        name: AppRoutes.billDetailName,
        builder: (context, state) => BillDetailPage(
          billId: state.pathParameters[RouteParams.billId]!,
          uri: state.uri,
        ),
      ),
    ],
  ),
];
