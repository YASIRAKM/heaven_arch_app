import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_enums.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/presentation/pages/advance_dialogs.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_enums.dart';
import 'package:heavens_architecture/features/equipment/presentation/pages/equipment_dialogs.dart';
import 'package:heavens_architecture/features/equipment/presentation/providers/equipment_mutation_controllers.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_state.dart';
import 'package:heavens_architecture/features/materials/presentation/pages/capture_bill_flow.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/workspace_action_launcher.dart';
import 'package:heavens_architecture/features/quotations/presentation/pages/quotation_dialogs.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_status_view.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_view_data.dart';
import 'package:heavens_architecture/features/settlement/presentation/pages/settlement_dialogs.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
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

    final saved = await showProjectClientReceiptDialog(
      context,
      ref,
      summary: summary,
    );
    if (saved == null) return;
    onSaved();
    _showSnack(
      messenger,
      'Receipt of ${formatMoney(saved.amount)} recorded: project credit and '
      'cashbook inflow posted.',
    );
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

    final outcome = await showCaptureBillFlow(
      context,
      ref,
      initialProjectId: detail.project.id,
      reviewInPlace: true,
    );
    if (outcome == null) return;
    onSaved();

    if (outcome.bill case final saved?) {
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
      return;
    }

    if (outcome.capture case final capture?) {
      final postedBillId = capture.resultMaterialBillId;
      switch (capture.state) {
        case CaptureState.confirmed:
          _showSnack(
            messenger,
            'Bill captured and posted to ${detail.project.name}.',
            actionLabel: postedBillId == null ? null : 'Open',
            onAction: postedBillId == null
                ? null
                : () => router.goNamed(
                    AppRoutes.billDetailName,
                    pathParameters: {RouteParams.billId: postedBillId},
                    queryParameters: here.toQueryParameters(),
                  ),
          );
        case CaptureState.rejected:
          _showSnack(messenger, 'Capture rejected.');
        case CaptureState.processing ||
            CaptureState.needsReview ||
            CaptureState.failed ||
            CaptureState.unknown:
          _showSnack(
            messenger,
            'Capture draft saved for review.',
            actionLabel: 'Open',
            onAction: () => router.goNamed(
              AppRoutes.captureDetailName,
              pathParameters: {RouteParams.captureId: capture.id},
              queryParameters: here.toQueryParameters(),
            ),
          );
      }
    }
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
