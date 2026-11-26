import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/features/equipment/presentation/equipment_labels.dart';
import 'package:heavens_architecture/features/equipment/presentation/equipment_route_query.dart';
import 'package:heavens_architecture/features/equipment/presentation/pages/equipment_dialogs.dart';
import 'package:heavens_architecture/features/equipment/presentation/providers/equipment_controllers.dart';
import 'package:heavens_architecture/features/equipment/presentation/widgets/equipment_list_view.dart';

/// `/operations/equipment`. The view and status filter come from the URL.
class EquipmentPage extends ConsumerWidget {
  const EquipmentPage({
    this.view = EquipmentView.equipment,
    this.statusFilter = ExpenseStatusFilter.all,
    super.key,
  });

  final EquipmentView view;
  final ExpenseStatusFilter statusFilter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final kind = view.kind;
    final status = statusFilter.status;
    final canManage = canManageEquipment(ref.watch(currentUserRoleProvider));
    final query = ref.watch(expenseListQueryControllerProvider(kind, status));

    void go({EquipmentView? newView, ExpenseStatusFilter? filter}) =>
        context.goNamed(
          AppRoutes.equipmentName,
          queryParameters: EquipmentRouteQuery.encode(
            view: newView ?? view,
            filter: filter ?? statusFilter,
          ),
        );

    return EquipmentListView(
      view: view,
      records: ref.watch(expenseListControllerProvider(kind, status)),
      counts: ref.watch(equipmentCountsControllerProvider),
      onRetryCounts: () => ref.invalidate(equipmentCountsControllerProvider),
      // `/reports/dashboard` is Owner/Admin only, so other roles keep the
      // record count instead of triggering a 403.
      overheadTotal: canManage
          ? ref.watch(monthToDateOverheadsControllerProvider)
          : null,
      onRetryOverheadTotal: canManage
          ? () => ref.invalidate(monthToDateOverheadsControllerProvider)
          : null,
      projectNames: ref.watch(equipmentProjectNamesControllerProvider),
      onRetryProjectNames: () =>
          ref.invalidate(equipmentProjectNamesControllerProvider),
      search: query.search ?? '',
      statusFilter: statusFilter,
      onViewChanged: (v) => go(newView: v, filter: ExpenseStatusFilter.all),
      onSearchChanged: (text) => ref
          .read(expenseListQueryControllerProvider(kind, status).notifier)
          .search(text),
      onStatusFilterChanged: (filter) => go(filter: filter),
      onPageChanged: (page) => ref
          .read(expenseListQueryControllerProvider(kind, status).notifier)
          .goToPage(page),
      onOpenRecord: (record) => context.goNamed(
        AppRoutes.expenseDetailName,
        pathParameters: {RouteParams.expenseId: record.id},
      ),
      onRetry: () => ref
        ..invalidate(expenseListControllerProvider(kind, status))
        ..invalidate(equipmentCountsControllerProvider)
        ..invalidate(equipmentProjectNamesControllerProvider)
        ..invalidate(monthToDateOverheadsControllerProvider),
      onAdd: canManage
          ? () => unawaited(showAssetExpenseEditor(context, kind: kind))
          : null,
    );
  }
}
