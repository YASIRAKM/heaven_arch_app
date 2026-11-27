import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/features/bills/presentation/bills_labels.dart';
import 'package:heavens_architecture/features/bills/presentation/widgets/bill_amounts_card.dart';
import 'package:heavens_architecture/features/bills/presentation/widgets/bill_lines_card.dart';
import 'package:heavens_architecture/features/bills/presentation/widgets/bill_returns_card.dart';
import 'package:heavens_architecture/features/materials/domain/entities/file_attachment.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:heavens_architecture/shared/widgets/module/record_detail_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// One material bill for review (UX §4.9 "expanded bill detail"): context,
/// every line, the server's net arithmetic, returns and source files.
/// Actions are null when the role or status does not allow them.
class BillDetailView extends StatelessWidget {
  const BillDetailView({
    required this.bill,
    required this.onRetry,
    required this.onBack,
    this.returnContext,
    this.onReturn,
    this.onReview,
    this.onEdit,
    this.onPost,
    this.onRecordReturn,
    this.onAttach,
    this.onVoid,
    this.onOpenVendor,
    this.onOpenProject,
    this.onOpenAttachment,
    this.busy = false,
    super.key,
  });

  final AsyncValue<MaterialBill> bill;
  final VoidCallback onRetry;
  final VoidCallback onBack;
  final ReturnContext? returnContext;
  final VoidCallback? onReturn;
  final VoidCallback? onReview;

  /// Opens the bill editor in Materials & bills.
  final VoidCallback? onEdit;

  /// "Confirm & post bill" with the confirmed net.
  final VoidCallback? onPost;

  /// Record goods returned against a posted bill.
  final VoidCallback? onRecordReturn;

  /// Choose and attach bill photos or PDFs.
  final VoidCallback? onAttach;
  final VoidCallback? onVoid;
  final VoidCallback? onOpenVendor;
  final VoidCallback? onOpenProject;
  final ValueChanged<FileAttachment>? onOpenAttachment;

  final bool busy;

  List<ModuleAction> _actions() => [
    if (onPost case final post?)
      ModuleAction(
        label: 'Confirm & post bill',
        icon: LucideIcons.send,
        emphasis: ModuleActionEmphasis.primary,
        onPressed: busy ? null : post,
      ),
    if (onReview case final review?)
      ModuleAction(
        label: 'Mark reviewed',
        icon: LucideIcons.circleCheck,
        emphasis: onPost == null
            ? ModuleActionEmphasis.primary
            : ModuleActionEmphasis.secondary,
        onPressed: busy ? null : review,
      ),
    if (onEdit case final edit?)
      ModuleAction(
        label: 'Edit bill',
        icon: LucideIcons.pencil,
        onPressed: busy ? null : edit,
      ),
    if (onRecordReturn case final recordReturn?)
      ModuleAction(
        label: 'Record return',
        icon: LucideIcons.undo2,
        onPressed: busy ? null : recordReturn,
      ),
    if (onAttach case final attach?)
      ModuleAction(
        label: 'Attach files',
        icon: LucideIcons.paperclip,
        emphasis: ModuleActionEmphasis.quiet,
        onPressed: busy ? null : attach,
      ),
    if (onOpenVendor case final vendor?)
      ModuleAction(
        label: 'Open vendor',
        icon: LucideIcons.store,
        emphasis: ModuleActionEmphasis.quiet,
        onPressed: vendor,
      ),
    if (onOpenProject case final project?)
      ModuleAction(
        label: 'Open project workspace',
        icon: LucideIcons.folderOpen,
        emphasis: ModuleActionEmphasis.quiet,
        onPressed: project,
      ),
    if (onVoid case final voidBill?)
      ModuleAction(
        label: 'Void bill',
        icon: LucideIcons.ban,
        emphasis: ModuleActionEmphasis.quiet,
        onPressed: busy ? null : voidBill,
      ),
  ];

  @override
  Widget build(BuildContext context) {
    return RecordDetailScaffold<MaterialBill>(
      record: bill,
      onRetry: onRetry,
      onBack: onBack,
      backLabel: 'Back to bills',
      builder: (context, bill, status) {
        final voidReason = bill.voidReason;
        return RecordDetailLayout(
          eyebrow: 'Bills review · ${bill.vendorName}',
          title: 'Bill ${bill.billNumber}',
          subtitle:
              '${bill.projectName ?? 'No project'} · '
              '${formatDate(bill.billDate)} · ${formatMoney(bill.netAmount)}',
          status: StatusBadge(label: bill.status.label, tone: bill.status.tone),
          isRefreshing: status.isRefreshing,
          refreshError: status.error == null
              ? null
              : asyncErrorMessage(status.error),
          returnContext: returnContext,
          onReturn: onReturn,
          actions: _actions(),
          notices: [
            if (voidReason != null)
              Callout(
                message: 'Voided: $voidReason',
                tone: CalloutTone.danger,
              ),
            const Callout(
              message:
                  'Posting is not payment. It creates no cashbook entry; a '
                  'vendor payment is recorded separately.',
            ),
          ],
          sections: [
            _ContextCard(bill: bill),
            BillAmountsCard(bill: bill),
            BillLinesCard(bill: bill),
            if (bill.returns.isNotEmpty) BillReturnsCard(bill: bill),
            _FilesCard(bill: bill, onOpenAttachment: onOpenAttachment),
          ],
        );
      },
    );
  }
}

class _ContextCard extends StatelessWidget {
  const _ContextCard({required this.bill});

  final MaterialBill bill;

  static String? _time(DateTime? utc) =>
      utc == null ? null : formatDateTime(utc);

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      title: 'Bill',
      subtitle: 'Vendor, project and source',
      child: DetailFieldList(
        fields: [
          DetailField(label: 'Vendor', value: bill.vendorName),
          DetailField(label: 'Project', value: bill.projectName),
          DetailField(label: 'Bill / estimate no.', value: bill.billNumber),
          DetailField(label: 'Bill date', value: formatDate(bill.billDate)),
          DetailField(label: 'Category', value: bill.category),
          DetailField(label: 'Site reference', value: bill.siteReference),
          DetailField(label: 'Source', value: bill.captureMode.sourceLabel),
          DetailField(label: 'Notes', value: bill.notes),
          DetailField(label: 'Reviewed', value: _time(bill.reviewedAtUtc)),
          DetailField(label: 'Posted', value: _time(bill.postedAtUtc)),
          DetailField(label: 'Voided', value: _time(bill.voidedAtUtc)),
        ],
      ),
    );
  }
}

class _FilesCard extends StatelessWidget {
  const _FilesCard({required this.bill, this.onOpenAttachment});

  final MaterialBill bill;
  final ValueChanged<FileAttachment>? onOpenAttachment;

  @override
  Widget build(BuildContext context) {
    final open = onOpenAttachment;
    return SurfaceCard(
      title: 'Source files',
      subtitle: 'Bill photos and PDFs',
      child: DetailFieldList(
        fields: bill.attachments.isEmpty
            ? const [DetailField(label: 'Files', value: 'None attached')]
            : [
                for (final file in bill.attachments)
                  DetailField(
                    label: file.contentType,
                    value: file.originalFileName,
                    onTap: open == null ? null : () => open(file),
                  ),
              ],
      ),
    );
  }
}
