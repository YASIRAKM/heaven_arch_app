import 'dart:async';

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/bills/presentation/bills_permissions.dart';
import 'package:heavens_architecture/features/bills/presentation/pages/bill_post_host.dart';
import 'package:heavens_architecture/features/bills/presentation/pages/bill_return_host.dart';
import 'package:heavens_architecture/features/bills/presentation/pages/bill_review_host.dart';
import 'package:heavens_architecture/features/bills/presentation/pages/bill_void_host.dart';
import 'package:heavens_architecture/features/bills/presentation/providers/bill_actions_controller.dart';
import 'package:heavens_architecture/features/bills/presentation/providers/bills_read_providers.dart';
import 'package:heavens_architecture/features/bills/presentation/widgets/bill_detail_view.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_status.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// `/money/bills/:billId`. Role and status decide which actions are offered;
/// the server re-checks every one.
class BillDetailPage extends ConsumerWidget {
  const BillDetailPage({required this.billId, required this.uri, super.key});

  final String billId;
  final Uri uri;

  /// `MaterialBillService.UpdateAsync` / `PostAsync`: only draft or reviewed
  /// bills can be edited or posted.
  static bool _isOpen(MaterialBill bill) => switch (bill.status) {
    MaterialBillStatus.draft || MaterialBillStatus.reviewed => true,
    MaterialBillStatus.posted ||
    MaterialBillStatus.voided ||
    MaterialBillStatus.unknown => false,
  };

  /// `VoidAsync` and `AddAttachmentsAsync`: any status but Voided.
  static bool _notVoided(MaterialBill bill) => switch (bill.status) {
    MaterialBillStatus.draft ||
    MaterialBillStatus.reviewed ||
    MaterialBillStatus.posted => true,
    MaterialBillStatus.voided || MaterialBillStatus.unknown => false,
  };

  /// `AddReturnAsync`: posted bills with something left to return.
  static bool _canReturn(MaterialBill bill) =>
      bill.status == MaterialBillStatus.posted &&
      bill.netAfterReturns > Decimal.zero;

  static String _summary(MaterialBill bill) =>
      '${bill.billNumber} · ${bill.vendorName} · '
      '${formatMoney(bill.netAmount)}';

  static String _postSummary(MaterialBill bill) =>
      '${bill.billNumber} · ${bill.vendorName} · '
      '${bill.projectName ?? 'No project'} · ${formatMoney(bill.netAmount)}';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final permissions = BillsPermissions(ref.watch(currentUserRoleProvider));
    final record = ref.watch(billDetailProvider(billId));
    final controller = billActionsControllerProvider(billId);
    final mutation = ref.watch(controller);
    final returnContext = ReturnContext.fromUri(uri);
    final bill = record.value;
    final here = ReturnContext(
      path: uri.toString(),
      label: bill == null ? 'Bill' : 'Bill ${bill.billNumber}',
    );

    Future<void> openDialog(Widget dialog, String success) async {
      ref.read(controller.notifier).reset();
      final done = await showRecordFormDialog<bool>(
        context: context,
        builder: (_) => dialog,
      );
      if (!context.mounted || done != true) return;
      context.showSnackBar(success);
    }

    ref.listen(controller, (previous, next) {
      if (ref.read(controller.notifier).action != BillAction.attach) return;
      if (next.result != null && previous?.result == null) {
        final count = ref.read(controller.notifier).attachedCount;
        context.showSnackBar(
          count == 1 ? '1 file attached.' : '$count files attached.',
        );
      } else if (next.failure case final failure?
          when previous?.failure == null) {
        context.showSnackBar(failureMessage(failure));
      }
    });

    final open = bill != null && _isOpen(bill);
    return BillDetailView(
      bill: record,
      busy: mutation.isRunning,
      onRetry: () => ref.invalidate(billDetailProvider(billId)),
      onBack: () => context.goNamed(AppRoutes.billsName),
      returnContext: returnContext,
      onReturn: returnContext == null
          ? null
          : () => context.go(returnContext.path),
      onReview:
          bill != null &&
              bill.status == MaterialBillStatus.draft &&
              permissions.canDoSiteWork
          ? () => unawaited(
              openDialog(
                BillReviewHost(billId: billId, summary: _summary(bill)),
                'Bill ${bill.billNumber} marked as reviewed.',
              ),
            )
          : null,
      onEdit: open && permissions.canDoSiteWork
          ? () => context.go(
              handoffLocation(
                AppRoutes.materials,
                query: {MaterialsQueryKeys.editBill: billId},
                returnTo: here,
              ),
            )
          : null,
      onPost: open && permissions.canManage
          ? () => unawaited(
              openDialog(
                BillPostHost(
                  billId: billId,
                  summary: _postSummary(bill),
                  netAmount: bill.netAmount,
                  hasProject: bill.projectId != null,
                ),
                'Bill ${bill.billNumber} posted. Vendor payable is updated.',
              ),
            )
          : null,
      onRecordReturn: bill != null && _canReturn(bill) && permissions.canManage
          ? () => unawaited(
              openDialog(
                BillReturnHost(
                  billId: billId,
                  summary: '${bill.billNumber} · ${bill.vendorName}',
                  remaining: bill.netAfterReturns,
                  hasProject: bill.projectId != null,
                ),
                'Return recorded against bill ${bill.billNumber}.',
              ),
            )
          : null,
      onAttach: bill != null && _notVoided(bill) && permissions.canAttach
          ? () {
              ref.read(controller.notifier).reset();
              unawaited(ref.read(controller.notifier).attach());
            }
          : null,
      onVoid: bill != null && _notVoided(bill) && permissions.canManage
          ? () => unawaited(
              openDialog(
                BillVoidHost(
                  billId: billId,
                  summary: _summary(bill),
                  isPosted: bill.status == MaterialBillStatus.posted,
                ),
                bill.status == MaterialBillStatus.posted
                    ? 'Bill ${bill.billNumber} voided and its ledger entries '
                          'reversed.'
                    : 'Bill ${bill.billNumber} voided.',
              ),
            )
          : null,
      onOpenVendor: bill == null
          ? null
          : () => context.goNamed(
              AppRoutes.vendorDetailName,
              pathParameters: {RouteParams.vendorId: bill.vendorId},
              queryParameters: here.toQueryParameters(),
            ),
      onOpenProject: switch (bill?.projectId) {
        final String projectId => () => context.goNamed(
          AppRoutes.projectWorkspaceTabName,
          pathParameters: {
            RouteParams.projectId: projectId,
            // The project workspace's Bills tab (`WorkspaceTab.bills.slug`).
            RouteParams.tab: 'bills',
          },
          queryParameters: here.toQueryParameters(),
        ),
        null => null,
      },
      onOpenAttachment: (file) => context.goNamed(
        AppRoutes.fileViewerName,
        pathParameters: {RouteParams.fileId: file.id},
        queryParameters: here.toQueryParameters(),
      ),
    );
  }
}
