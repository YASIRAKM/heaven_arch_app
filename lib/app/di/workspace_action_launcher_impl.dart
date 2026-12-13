import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_enums.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/presentation/pages/advance_dialogs.dart';
import 'package:heavens_architecture/features/advances/presentation/providers/advances_queries.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_enums.dart';
import 'package:heavens_architecture/features/equipment/presentation/pages/equipment_dialogs.dart';
import 'package:heavens_architecture/features/equipment/presentation/providers/equipment_mutation_controllers.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/presentation/pages/bill_editor_host.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/bill_form_controller.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/workspace_action_launcher.dart';
import 'package:heavens_architecture/features/quotations/presentation/pages/quotation_dialogs.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_status_view.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_view_data.dart';
import 'package:heavens_architecture/features/settlement/presentation/pages/settlement_dialogs.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/loading_state.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// Composition-root implementation of [WorkspaceActionLauncher] (`F15`).
/// Invokes each target feature's validated dialog directly over Project
/// Workspace without switching top-level shell destinations.
final class WorkspaceActionLauncherImpl implements WorkspaceActionLauncher {
  const WorkspaceActionLauncherImpl();

  ReturnContext _here(BuildContext context) => ReturnContext(
    path: GoRouterState.of(context).uri.toString(),
    label: 'Project workspace',
  );

  void _showSnack(
    ScaffoldMessengerState messenger,
    String message, {
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          action: actionLabel == null || onAction == null
              ? null
              : SnackBarAction(label: actionLabel, onPressed: onAction),
        ),
      );
  }

  @override
  Future<void> addQuotation(
    BuildContext context,
    WidgetRef ref, {
    required ProjectDetail detail,
    required VoidCallback onSaved,
  }) async {
    final project = detail.project;
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    final here = _here(context);

    final saved = await showQuotationBuilder(
      context,
      ref,
      projectId: project.id,
      projectName: '${project.name} · ${project.clientName}',
    );
    if (saved == null) return;
    onSaved();
    _showSnack(
      messenger,
      'Draft ${saved.quotationNumber} saved. It has no ledger effect.',
      actionLabel: 'Open',
      onAction: () => router.goNamed(
        AppRoutes.quotationDetailName,
        pathParameters: {RouteParams.quotationId: saved.id},
        queryParameters: here.toQueryParameters(),
      ),
    );
  }

  @override
  Future<void> addCredit(
    BuildContext context,
    WidgetRef ref, {
    required ProjectDetail detail,
    required VoidCallback onSaved,
  }) async {
    final messenger = ScaffoldMessenger.of(context);
    final accounts = await _loadCashAccounts(context, ref, messenger);
    if (accounts == null || !context.mounted) return;

    final project = detail.project;
    final summary = AdvanceProjectSummary(
      project: AdvanceProject(
        id: project.id,
        name: project.name,
        clientId: project.clientId,
        clientName: project.clientName,
        status: switch (project.status) {
          ProjectStatus.planned => AdvanceProjectStatus.planned,
          ProjectStatus.active => AdvanceProjectStatus.active,
          ProjectStatus.onHold => AdvanceProjectStatus.onHold,
          ProjectStatus.closed => AdvanceProjectStatus.closed,
          ProjectStatus.unknown => AdvanceProjectStatus.unknown,
        },
      ),
      advancesReceived: detail.balance.advancesReceived,
      balance: detail.balance.balance,
    );

    final saved = await showRecordClientReceiptDialog(
      context,
      ref,
      summary: summary,
      accounts: accounts,
    );
    if (saved == null) return;
    onSaved();
    _showSnack(
      messenger,
      'Receipt of ${formatMoney(saved.amount)} recorded: project credit and '
      'cashbook inflow posted.',
    );
  }

  Future<List<CashAccountOption>?> _loadCashAccounts(
    BuildContext context,
    WidgetRef ref,
    ScaffoldMessengerState messenger,
  ) async {
    final existing = ref.read(cashAccountsProvider).value;
    if (existing != null) return existing;

    var cancelled = false;
    final loaderFuture = ref.read(cashAccountsProvider.future);
    final navigator = Navigator.of(context);
    unawaited(
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => AlertDialog(
          content: const SizedBox(
            height: 96,
            child: LoadingState(message: 'Loading cash accounts…'),
          ),
          actions: [
            TextButton(
              onPressed: () {
                cancelled = true;
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Cancel'),
            ),
          ],
        ),
      ),
    );

    try {
      final accounts = await loaderFuture;
      if (!cancelled && context.mounted && navigator.canPop()) {
        navigator.pop();
      }
      return cancelled ? null : accounts;
    } on Object catch (error) {
      if (!cancelled && context.mounted && navigator.canPop()) {
        navigator.pop();
      }
      if (!cancelled) {
        _showSnack(
          messenger,
          'Could not load cash accounts: ${asyncErrorMessage(error)}',
        );
      }
      return null;
    }
  }

  @override
  Future<void> addBill(
    BuildContext context,
    WidgetRef ref, {
    required ProjectDetail detail,
    required VoidCallback onSaved,
  }) async {
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    final here = _here(context);
    ref.invalidate(billFormControllerProvider);

    final saved = await showRecordFormDialog<MaterialBill>(
      context: context,
      builder: (_) => BillEditorHost(initialProjectId: detail.project.id),
    );
    if (saved == null) return;
    onSaved();
    _showSnack(
      messenger,
      'Bill ${saved.billNumber} saved as a draft.',
      actionLabel: 'Open',
      onAction: () => router.goNamed(
        AppRoutes.billDetailName,
        pathParameters: {RouteParams.billId: saved.id},
        queryParameters: here.toQueryParameters(),
      ),
    );
  }

  @override
  Future<void> addSiteExpense(
    BuildContext context,
    WidgetRef ref, {
    required ProjectDetail detail,
    required VoidCallback onSaved,
  }) async {
    ref.invalidate(assetExpenseEditorControllerProvider);
    final project = detail.project;
    final saved = await showAssetExpenseEditor(
      context,
      kind: AssetExpenseKind.siteExpense,
      initialProjectId: project.id,
      initialProjectName: '${project.name} · ${project.clientName}',
    );
    if (saved != null) onSaved();
  }

  @override
  Future<void> addSettlement(
    BuildContext context,
    WidgetRef ref, {
    required ProjectDetail detail,
    required VoidCallback onSaved,
  }) async {
    final project = detail.project;
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    final here = _here(context);

    final projectData = SettlementProjectViewData(
      id: project.id,
      name: project.name,
      clientName: project.clientName,
      place: project.place,
      status: switch (project.status) {
        ProjectStatus.planned => SettlementProjectStatusView.planned,
        ProjectStatus.active => SettlementProjectStatusView.active,
        ProjectStatus.onHold => SettlementProjectStatusView.onHold,
        ProjectStatus.closed => SettlementProjectStatusView.closed,
        ProjectStatus.unknown => SettlementProjectStatusView.unknown,
      },
    );

    final saved = await showStartSettlementDialog(
      context,
      ref,
      project: projectData,
    );
    if (saved == null) return;
    onSaved();
    final id = saved.id;
    _showSnack(
      messenger,
      'Draft settlement saved.',
      actionLabel: id == null ? null : 'Open',
      onAction: id == null
          ? null
          : () => router.goNamed(
              AppRoutes.settlementDetailName,
              pathParameters: {RouteParams.settlementId: id},
              queryParameters: here.toQueryParameters(),
            ),
    );
  }
}
