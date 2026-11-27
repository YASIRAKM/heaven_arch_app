import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_list_query.dart';
import 'package:heavens_architecture/features/payroll/presentation/pages/payroll_page.dart';
import 'package:heavens_architecture/features/payroll/presentation/pages/payroll_run_detail_page.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// Routes owned by the payroll module. `app_router.dart` mounts them in their
/// destination's branch; this module edits only this file, taking every path
/// and name from `AppRoutes` (see `docs/features/foundation/f11-shell.md`).
///
/// The list view, status and page are URL query parameters
/// ([PayrollQueryKeys]), so a refresh or shared link opens the same view. An
/// Attendance handoff passes `?week=yyyy-MM-dd`.
List<RouteBase> payrollRoutes() => [
  GoRoute(
    path: AppRoutes.payroll,
    name: AppRoutes.payrollName,
    builder: (context, state) => PayrollPage(
      query: PayrollListQuery.fromQuery(state.uri.queryParameters),
      returnContext: ReturnContext.fromUri(state.uri),
    ),
    routes: [
      GoRoute(
        path: AppRoutes.payrollRunDetailSegment,
        name: AppRoutes.payrollRunDetailName,
        builder: (context, state) => PayrollRunDetailPage(
          runId: state.pathParameters[RouteParams.runId] ?? '',
          returnContext: ReturnContext.fromUri(state.uri),
        ),
      ),
    ],
  ),
];
