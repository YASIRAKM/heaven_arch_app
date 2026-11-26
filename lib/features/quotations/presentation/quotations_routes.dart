import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_list_filter.dart';
import 'package:heavens_architecture/features/quotations/presentation/pages/quotation_detail_page.dart';
import 'package:heavens_architecture/features/quotations/presentation/pages/quotations_list_page.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// Routes owned by the quotations module. `app_router.dart` mounts them in their
/// destination's branch; this module edits only this file, taking every path
/// and name from `AppRoutes` (see `docs/features/foundation/f11-shell.md`).
///
/// The list reads `projectId` and `status` from the query, so a refresh, a
/// shared link or a project workspace handoff opens the same view.
List<RouteBase> quotationsRoutes() => [
  GoRoute(
    path: AppRoutes.quotations,
    name: AppRoutes.quotationsName,
    builder: (context, state) {
      final query = state.uri.queryParameters;
      final projectId = query[QuotationsQueryKeys.projectId]?.trim();
      return QuotationsListPage(
        location: state.uri.toString(),
        projectId: projectId == null || projectId.isEmpty ? null : projectId,
        filter: QuotationListFilter.fromQuery(
          query[QuotationsQueryKeys.status],
        ),
        returnContext: ReturnContext.fromUri(state.uri),
      );
    },
    routes: [
      GoRoute(
        path: AppRoutes.quotationDetailSegment,
        name: AppRoutes.quotationDetailName,
        builder: (context, state) {
          // go_router only matches this route with a non-empty segment.
          return QuotationDetailPage(
            quotationId: state.pathParameters[RouteParams.quotationId]!,
            location: state.uri.toString(),
            returnContext: ReturnContext.fromUri(state.uri),
          );
        },
      ),
    ],
  ),
];
