import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_status.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_summary.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_labels.dart';
import 'package:heavens_architecture/features/quotations/presentation/widgets/quotation_flow_steps.dart';
import 'package:heavens_architecture/features/quotations/presentation/widgets/quotation_phases_card.dart';
import 'package:heavens_architecture/features/quotations/presentation/widgets/quotation_revision_history_card.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:heavens_architecture/shared/widgets/module/record_detail_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The actions a quotation detail offers. A null callback hides the action;
/// the Page decides from the role and status.
@immutable
final class QuotationDetailActions {
  const QuotationDetailActions({
    this.onEdit,
    this.onSubmit,
    this.onApprove,
    this.onReject,
    this.onRevise,
    this.onDownloadPdf,
    this.isDownloadingPdf = false,
    this.editBlockedReason,
    this.approveBlockedReason,
    this.reviseBlockedReason,
    this.closedNotice,
  });

  final VoidCallback? onEdit;
  final VoidCallback? onSubmit;
  final VoidCallback? onApprove;
  final VoidCallback? onReject;
  final VoidCallback? onRevise;

  /// Downloads this version's PDF and saves it on the device.
  final VoidCallback? onDownloadPdf;

  /// True while a download is in flight; the button is then disabled.
  final bool isDownloadingPdf;

  /// Shows Edit disabled with this reason instead of hiding it.
  final String? editBlockedReason;

  /// Shows Approve disabled with this reason instead of hiding it.
  final String? approveBlockedReason;

  /// Shows Revise disabled with this reason instead of hiding it.
  final String? reviseBlockedReason;

  /// Shown as a notice when the project is closed.
  final String? closedNotice;
}

/// One quotation version: header with status and actions, totals, cost
/// structure, details, approval record and revision history (React detail
/// drawer and `QuotationPreview`, as a deep-linkable page).
class QuotationDetailView extends StatelessWidget {
  const QuotationDetailView({
    required this.quotation,
    required this.revisions,
    required this.onBack,
    required this.onOpenRevision,
    required this.onOpenProject,
    this.actions = const QuotationDetailActions(),
    this.returnContext,
    this.onReturn,
    this.onRetry,
    this.onRetryRevisions,
    super.key,
  });

  final AsyncValue<Quotation> quotation;

  /// Every version of this quotation, oldest first.
  final AsyncValue<List<QuotationSummary>> revisions;
  final QuotationDetailActions actions;
  final ReturnContext? returnContext;
  final VoidCallback? onReturn;

  /// Back to the list, offered when the record is missing or not allowed.
  final VoidCallback onBack;
  final ValueChanged<String> onOpenRevision;
  final ValueChanged<String> onOpenProject;
  final VoidCallback? onRetry;
  final VoidCallback? onRetryRevisions;

  @override
  Widget build(BuildContext context) {
    return RecordDetailScaffold<Quotation>(
      record: quotation,
      onRetry: onRetry,
      onBack: onBack,
      backLabel: 'Back to quotations',
      builder: (context, q, status) => RecordDetailLayout(
        eyebrow: 'Money · quotation',
        title: '${q.quotationNumber} · ${q.title}',
        subtitle: '${q.projectName} · ${q.kind.label} · revision v${q.version}',
        status: StatusBadge(label: q.status.label, tone: q.status.tone),
        actions: _actions(q),
        returnContext: returnContext,
        onReturn: onReturn,
        isRefreshing: status.isRefreshing,
        refreshError: status.error == null
            ? null
            : asyncErrorMessage(status.error),
        metrics: [
          MetricData(
            label: 'Labour',
            value: formatMoneyCompact(q.totalLabor),
            note: 'All phases',
            icon: LucideIcons.hardHat,
          ),
          MetricData(
            label: 'Materials',
            value: formatMoneyCompact(q.constructionMaterialSubtotal),
            note: 'Construction materials',
            icon: LucideIcons.package,
          ),
          MetricData(
            label: 'Design & Permissions',
            value: formatMoneyCompact(q.designFees),
            note: 'Fees kept separate',
            icon: LucideIcons.fileText,
          ),
          MetricData(
            label: 'Grand total',
            value: formatMoneyCompact(q.grandTotal),
            note: q.status == QuotationStatus.approved
                ? 'Project credit, not cash'
                : 'No project credit until approved',
            icon: LucideIcons.circleCheck,
            tone: q.status == QuotationStatus.approved
                ? MetricTone.positive
                : MetricTone.neutral,
          ),
        ],
        notices: [
          if (actions.closedNotice case final closed?)
            Callout(message: closed, tone: CalloutTone.warning),
          QuotationFlowSteps(status: q.status),
          ..._statusNotices(q),
          QuotationPhasesCard(quotation: q),
        ],
        sections: [
          SurfaceCard(
            title: 'Details',
            child: DetailFieldList(fields: _details(q)),
          ),
          SurfaceCard(
            title: 'Review record',
            child: DetailFieldList(fields: _review(q)),
          ),
          QuotationRevisionHistoryCard(
            currentId: q.id,
            revisions: revisions,
            onOpen: onOpenRevision,
            onRetry: onRetryRevisions,
          ),
        ],
      ),
    );
  }

  List<ModuleAction> _actions(Quotation q) => [
    if (actions.onApprove != null || actions.approveBlockedReason != null)
      ModuleAction(
        label: 'Approve quotation',
        icon: LucideIcons.circleCheck,
        emphasis: ModuleActionEmphasis.primary,
        onPressed: actions.approveBlockedReason == null
            ? actions.onApprove
            : null,
        disabledReason: actions.approveBlockedReason,
      ),
    if (actions.onReject case final reject?)
      ModuleAction(
        label: 'Reject',
        icon: LucideIcons.circleX,
        onPressed: reject,
      ),
    if (actions.onSubmit case final submit?)
      ModuleAction(
        label: 'Submit for review',
        icon: LucideIcons.send,
        emphasis: ModuleActionEmphasis.primary,
        onPressed: submit,
      ),
    if (actions.onEdit != null || actions.editBlockedReason != null)
      ModuleAction(
        label: 'Edit draft',
        icon: LucideIcons.pencil,
        onPressed: actions.editBlockedReason == null ? actions.onEdit : null,
        disabledReason: actions.editBlockedReason,
      ),
    if (actions.onRevise != null || actions.reviseBlockedReason != null)
      ModuleAction(
        label: 'Revise',
        icon: LucideIcons.copyPlus,
        onPressed: actions.reviseBlockedReason == null
            ? actions.onRevise
            : null,
        disabledReason: actions.reviseBlockedReason,
      ),
    if (actions.onDownloadPdf case final download?)
      ModuleAction(
        label: actions.isDownloadingPdf ? 'Downloading PDF…' : 'Download PDF',
        icon: LucideIcons.fileDown,
        onPressed: actions.isDownloadingPdf ? null : download,
      ),
    ModuleAction(
      label: 'Open project workspace',
      icon: LucideIcons.folderKanban,
      emphasis: ModuleActionEmphasis.quiet,
      onPressed: () => onOpenProject(q.projectId),
    ),
  ];

  static List<Widget> _statusNotices(Quotation q) => [
    if (q.status == QuotationStatus.rejected)
      Callout(
        message: 'Rejected: ${q.rejectReason ?? 'no reason recorded'}',
        tone: CalloutTone.danger,
      ),
    if (q.status == QuotationStatus.superseded)
      const Callout(
        message:
            'A later revision replaced this one. It is kept for history and '
            'carries no project credit.',
      ),
    if (q.status == QuotationStatus.draft ||
        q.status == QuotationStatus.submitted)
      const Callout(
        message:
            'Drafts and submitted quotations do not affect project credit.',
      ),
  ];

  static List<DetailField> _details(Quotation q) => [
    DetailField(label: 'Quotation number', value: q.quotationNumber),
    DetailField(label: 'Revision', value: 'v${q.version}'),
    DetailField(label: 'Type', value: q.kind.label),
    DetailField(label: 'Project', value: q.projectName),
    DetailField(label: 'Quotation date', value: formatDate(q.quotationDate)),
    DetailField(
      label: 'Valid until',
      value: q.validUntil == null ? null : formatDate(q.validUntil!),
    ),
    DetailField(label: 'Notes', value: q.notes),
  ];

  static List<DetailField> _review(Quotation q) => [
    DetailField(label: 'Created', value: formatDateTime(q.createdAtUtc)),
    DetailField(
      label: 'Submitted',
      value: q.submittedAtUtc == null
          ? null
          : formatDateTime(q.submittedAtUtc!),
    ),
    DetailField(
      label: 'Approved',
      value: q.approvedAtUtc == null ? null : formatDateTime(q.approvedAtUtc!),
    ),
    // The API returns the approver's id only, not a name.
    DetailField(
      label: 'Approver',
      value: q.approvedByUserId == null ? null : 'Recorded',
    ),
    DetailField(
      label: 'Rejected',
      value: q.rejectedAtUtc == null ? null : formatDateTime(q.rejectedAtUtc!),
    ),
    DetailField(label: 'Reject reason', value: q.rejectReason),
    DetailField(label: 'Last updated', value: formatDateTime(q.updatedAtUtc)),
  ];
}
