import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_payment.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_action_result.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_action_rules.dart';
import 'package:heavens_architecture/features/payroll/presentation/pages/payroll_flows.dart';
import 'package:heavens_architecture/features/payroll/presentation/pages/payroll_page.dart';
import 'package:heavens_architecture/features/payroll/presentation/pages/payroll_pdf_flow.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_run_detail_controller.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_run_pdf_download_controller.dart';
import 'package:heavens_architecture/features/payroll/presentation/widgets/payroll_run_detail_view.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// `/money/payroll/:runId`: one run, re-fetched by id so a deep link or a
/// web refresh shows the same screen.
class PayrollRunDetailPage extends ConsumerWidget {
  const PayrollRunDetailPage({
    required this.runId,
    this.returnContext,
    super.key,
  });

  final String runId;

  /// Set when another module handed over to this run.
  final ReturnContext? returnContext;

  /// Waits for a dialog flow and reports a confirmed write.
  static Future<void> _report(
    BuildContext context,
    Future<PayrollActionResult?> flow,
  ) async {
    final result = await flow;
    if (result == null || !context.mounted) return;
    context.showSnackBar(payrollResultMessage(result.kind));
  }

  Future<void> _reviewLine(
    BuildContext context,
    WidgetRef ref, {
    required PayrollRun run,
    required PayrollPayment payment,
    required bool canManage,
  }) async {
    final selection = await PayrollFlows.reviewLine(
      context,
      run: run,
      payment: payment,
      canMarkPaid: canManage && PayrollActionRules.canMarkPaid(run, payment),
      canCancel: canManage && PayrollActionRules.canCancel(payment),
    );
    if (selection == null || !context.mounted) return;
    final here = ReturnContext(
      path: GoRouterState.of(context).uri.toString(),
      label: 'Payroll run',
    );
    switch (selection.choice) {
      case PayrollLineChoice.markPaid:
        await _report(context, PayrollFlows.markPaid(context, ref, payment));
      case PayrollLineChoice.cancel:
        await _report(
          context,
          PayrollFlows.cancelPayment(context, ref, payment),
        );
      case PayrollLineChoice.project:
        final projectId = selection.projectId;
        if (projectId == null) return;
        context.go(
          handoffLocation(
            AppRoutes.projectWorkspace.replaceFirst(
              ':${RouteParams.projectId}',
              Uri.encodeComponent(projectId),
            ),
            returnTo: here,
          ),
        );
      case PayrollLineChoice.cashbook:
        final paidDate = payment.paidDate;
        final day = paidDate == null ? null : DateOnly.format(paidDate);
        context.go(
          handoffLocation(
            AppRoutes.cashbook,
            query: {
              CashbookQuery.sourceType: CashSourceTypes.payrollPayment,
              CashbookQuery.sourceId: payment.id,
              if (day != null) ...{
                CashbookQuery.from: day,
                CashbookQuery.to: day,
              },
            },
            returnTo: here,
          ),
        );
      case PayrollLineChoice.edit || PayrollLineChoice.delete:
        return;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = payrollRunDetailControllerProvider(runId);
    final detail = ref.watch(provider);
    final canManage = PayrollActionRules.canManage(
      ref.watch(currentUserRoleProvider),
    );
    final data = detail.value;
    // Watched so the download controller stays alive while it runs.
    final downloadingPdf = ref
        .watch(payrollRunPdfDownloadControllerProvider)
        .isLoading;
    final back = returnContext;
    return PayrollRunDetailView(
      detail: detail,
      returnContext: back,
      onReturn: back == null ? null : () => context.go(back.path),
      onRetry: () => ref.invalidate(provider),
      onBack: () => context.goNamed(AppRoutes.payrollName),
      onReviewLine: (payment) => unawaited(
        _reviewLine(
          context,
          ref,
          run: data!.run,
          payment: payment,
          canManage: canManage,
        ),
      ),
      onApprove:
          canManage && data != null && PayrollActionRules.canApprove(data)
          ? () => unawaited(
              _report(context, PayrollFlows.approve(context, ref, data.run)),
            )
          : null,
      // `GET /payroll/runs/{runId}/pdf` is Owner/Admin and has no status
      // precondition; the same document comes through `POST /exports`.
      onDownloadPdf: canManage && data != null
          ? () => unawaited(PayrollPdfFlow.download(context, ref, data.run))
          : null,
      isDownloadingPdf: downloadingPdf,
      onExportPdf: canManage && data != null
          ? () => unawaited(PayrollPdfFlow.export(context, ref, data.run))
          : null,
      onAddMissingEmployees:
          canManage &&
              data != null &&
              PayrollActionRules.canAddMissingEmployees(data.run)
          ? () => unawaited(
              _report(
                context,
                PayrollFlows.addMissingEmployees(context, ref, data.run),
              ),
            )
          : null,
    );
  }
}
