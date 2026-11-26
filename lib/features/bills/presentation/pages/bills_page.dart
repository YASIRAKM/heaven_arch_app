import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/bills/presentation/bills_query.dart';
import 'package:heavens_architecture/features/bills/presentation/providers/bills_list_query_controller.dart';
import 'package:heavens_architecture/features/bills/presentation/providers/bills_read_providers.dart';
import 'package:heavens_architecture/features/bills/presentation/widgets/bills_list_view.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_status.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// `/money/bills`. The status filter comes from the URL; search and page
/// from [BillsListQueryController]. Any member may read the queue
/// (`GET /material-bills`).
class BillsPage extends ConsumerWidget {
  const BillsPage({required this.uri, super.key});

  final Uri uri;

  static const _label = 'Bills review';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = BillsQueryParsing.status(
      uri.queryParameters[BillsQueryKeys.status],
    );
    final scope = billsScope(status);
    final query = ref.watch(billsListQueryControllerProvider(scope));
    final queryController = ref.read(
      billsListQueryControllerProvider(scope).notifier,
    );
    final metrics = ref.watch(billsMetricsProvider);
    final here = ReturnContext(path: uri.toString(), label: _label);

    void openBill(String billId) => context.goNamed(
      AppRoutes.billDetailName,
      pathParameters: {RouteParams.billId: billId},
      queryParameters: here.toQueryParameters(),
    );

    void setStatus(MaterialBillStatus? next) => context.go(
      Uri(
        path: AppRoutes.bills,
        queryParameters: next == null
            ? null
            : {BillsQueryKeys.status: next.name},
      ).toString(),
    );

    final nextDraftId = metrics.value?.nextDraftId;
    return BillsListView(
      bills: ref.watch(billsPageProvider(status)),
      metrics: metrics,
      status: status,
      search: query.search,
      onStatusChanged: setStatus,
      onSearchChanged: queryController.setSearch,
      onPageChanged: queryController.setPage,
      onClearFilters: () {
        queryController.clear();
        setStatus(null);
      },
      onOpenBill: (bill) => openBill(bill.id),
      onOpenMaterials: () => context.goNamed(AppRoutes.materialsName),
      onReviewNext: nextDraftId == null ? null : () => openBill(nextDraftId),
      onRetry: () {
        ref
          ..invalidate(billsMetricsProvider)
          ..invalidate(billsPageProvider(status));
      },
    );
  }
}
