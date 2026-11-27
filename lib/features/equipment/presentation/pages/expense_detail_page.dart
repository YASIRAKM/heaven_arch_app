import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_enums.dart';
import 'package:heavens_architecture/features/equipment/presentation/equipment_labels.dart';
import 'package:heavens_architecture/features/equipment/presentation/equipment_route_query.dart';
import 'package:heavens_architecture/features/equipment/presentation/pages/equipment_dialogs.dart';
import 'package:heavens_architecture/features/equipment/presentation/providers/equipment_controllers.dart';
import 'package:heavens_architecture/features/equipment/presentation/widgets/expense_detail_view.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// `/operations/equipment/:expenseId`.
class ExpenseDetailPage extends ConsumerWidget {
  const ExpenseDetailPage({
    required this.expenseId,
    this.returnContext,
    super.key,
  });

  final String expenseId;
  final ReturnContext? returnContext;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canManage = canManageEquipment(ref.watch(currentUserRoleProvider));
    final record = ref.watch(expenseDetailControllerProvider(expenseId));
    final current = record.value;
    final back = returnContext;

    return ExpenseDetailView(
      record: record,
      projectNames: ref.watch(equipmentProjectNamesControllerProvider),
      onRetryProjectNames: () =>
          ref.invalidate(equipmentProjectNamesControllerProvider),
      returnContext: back,
      onReturn: back == null ? null : () => context.go(back.path),
      onBack: () => context.goNamed(
        AppRoutes.equipmentName,
        queryParameters: current == null
            ? const {}
            : EquipmentRouteQuery.encode(view: _viewFor(current.kind)),
      ),
      onRetry: () => ref.invalidate(expenseDetailControllerProvider(expenseId)),
      onOpenProject: (projectId) => context.go(
        handoffLocation(
          AppRoutes.projectWorkspace.replaceFirst(
            ':${RouteParams.projectId}',
            Uri.encodeComponent(projectId),
          ),
          returnTo: ReturnContext(
            path: GoRouterState.of(context).uri.toString(),
            label: current?.name ?? 'record',
          ),
        ),
      ),
      onOpenAttachment: (attachmentId) => context.goNamed(
        AppRoutes.fileViewerName,
        pathParameters: {RouteParams.fileId: attachmentId},
        queryParameters: ReturnContext(
          path: GoRouterState.of(context).uri.toString(),
          label: current?.name ?? 'record',
        ).toQueryParameters(),
      ),
      onCorrect: canManage && current != null && !current.isVoided
          ? () => unawaited(
              showAssetExpenseEditor(
                context,
                kind: current.kind,
                existing: current,
              ),
            )
          : null,
      onVoid: canManage && current != null && !current.isVoided
          ? () => unawaited(showVoidAssetExpense(context, record: current))
          : null,
    );
  }

  static EquipmentView _viewFor(AssetExpenseKind kind) => switch (kind) {
    AssetExpenseKind.overhead => EquipmentView.overheads,
    AssetExpenseKind.siteExpense => EquipmentView.siteExpenses,
    AssetExpenseKind.asset ||
    AssetExpenseKind.unknown => EquipmentView.equipment,
  };
}
