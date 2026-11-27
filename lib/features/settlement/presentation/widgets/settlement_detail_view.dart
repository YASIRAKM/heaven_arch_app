import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_labels.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_status_view.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_status_view.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_view_data.dart';
import 'package:heavens_architecture/features/settlement/presentation/widgets/settlement_breakdown_card.dart';
import 'package:heavens_architecture/features/settlement/presentation/widgets/settlement_metrics.dart';
import 'package:heavens_architecture/features/settlement/presentation/widgets/settlement_quotations_card.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:heavens_architecture/shared/widgets/module/record_detail_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// One saved settlement (`/money/settlement/:settlementId`): status, the
/// locked or draft figures, included quotations, notes and the actions its
/// status allows (API lifecycle Draft → Finalized → Superseded).
///
/// Which actions appear follows the status; whether they are enabled is
/// the page's decision (role), passed as nullable callbacks with reasons.
///
/// Reopen is shown only when the project is Closed and this settlement is
/// the one that closed it: the server rejects a reopen of any project that
/// is not Closed (`ProjectService.ReopenAsync`, `INVALID_STATE`), and an
/// older finalized snapshot does not own a later close.
class SettlementDetailView extends StatelessWidget {
  const SettlementDetailView({
    required this.settlement,
    required this.onOpenProject,
    this.onFinalize,
    this.finalizeDisabledReason,
    this.onReopenProject,
    this.reopenDisabledReason,
    this.onDownloadCertificate,
    this.certificateDisabledReason,
    this.isDownloadingCertificate = false,
    this.projectStatus,
    this.closedProject = false,
    this.returnContext,
    this.onReturn,
    this.onBack,
    this.onRetry,
    super.key,
  });

  final AsyncValue<SettlementViewData> settlement;

  /// Opens the project's settlement view.
  final VoidCallback onOpenProject;

  /// Shown for a draft.
  final VoidCallback? onFinalize;
  final String? finalizeDisabledReason;

  /// Shown for the finalized settlement that closed a still-closed project.
  final VoidCallback? onReopenProject;
  final String? reopenDisabledReason;

  /// Shown for a finalized settlement: saves the closing certificate
  /// (`GET /settlements/{id}/pdf`).
  final VoidCallback? onDownloadCertificate;
  final String? certificateDisabledReason;

  /// A certificate download is in flight; the action is disabled.
  final bool isDownloadingCertificate;

  /// The project's current status (`GET /projects/{id}`), or null while it
  /// is unknown. `SettlementDto` does not carry it.
  final SettlementProjectStatusView? projectStatus;

  /// True when this settlement is the one that closed the project: the
  /// latest finalized settlement of a closed project (the API sets
  /// `Project.ClosedBySettlementId` on finalize but does not return it).
  final bool closedProject;
  final ReturnContext? returnContext;
  final VoidCallback? onReturn;
  final VoidCallback? onBack;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return RecordDetailScaffold<SettlementViewData>(
      record: settlement,
      onRetry: onRetry,
      onBack: onBack,
      backLabel: 'Back to settlements',
      builder: (context, s, status) => RecordDetailLayout(
        eyebrow: 'Final settlement · ${s.clientName}',
        title: s.displayNumber,
        subtitle: s.projectName,
        icon: LucideIcons.clipboardCheck,
        status: StatusBadge(label: s.status.label, tone: s.status.tone),
        isRefreshing: status.isRefreshing,
        refreshError: status.error == null
            ? null
            : asyncErrorMessage(status.error),
        returnContext: returnContext,
        onReturn: onReturn,
        actions: [
          if (s.status == SettlementStatusView.draft)
            ModuleAction(
              label: 'Finalize & close project',
              icon: LucideIcons.badgeCheck,
              emphasis: ModuleActionEmphasis.primary,
              onPressed: onFinalize,
              disabledReason: finalizeDisabledReason,
            ),
          if (s.status == SettlementStatusView.finalized)
            ModuleAction(
              label: isDownloadingCertificate
                  ? 'Downloading certificate…'
                  : 'Download certificate',
              icon: LucideIcons.fileDown,
              onPressed: isDownloadingCertificate
                  ? null
                  : onDownloadCertificate,
              disabledReason: isDownloadingCertificate
                  ? null
                  : certificateDisabledReason,
            ),
          if (_canOfferReopen(s))
            ModuleAction(
              label: 'Reopen project',
              icon: LucideIcons.lockOpen,
              onPressed: onReopenProject,
              disabledReason: reopenDisabledReason,
            ),
          ModuleAction(
            label: 'Open project settlement',
            icon: LucideIcons.folderOpen,
            emphasis: ModuleActionEmphasis.quiet,
            onPressed: onOpenProject,
          ),
        ],
        metrics: settlementMetrics(s.figures),
        notices: [
          _StatusNotice(
            settlement: s,
            projectStatus: projectStatus,
            closedProject: closedProject,
          ),
        ],
        sections: [
          SurfaceCard(
            title: 'Settlement',
            child: DetailFieldList(
              fields: [
                DetailField(label: 'Number', value: s.settlementNumber),
                DetailField(label: 'Version', value: 'v${s.version}'),
                DetailField(
                  label: 'Settlement date',
                  value: formatDate(s.settlementDate),
                ),
                DetailField(label: 'Project', value: s.projectName),
                DetailField(label: 'Client', value: s.clientName),
                DetailField(
                  label: 'Saved',
                  value: _dateTime(s.createdAtUtc),
                ),
                DetailField(
                  label: 'Finalized',
                  value: _dateTime(s.finalizedAtUtc),
                ),
                if (s.hasRecordedApprover)
                  const DetailField(label: 'Approver', value: 'Recorded'),
                DetailField(
                  label: 'Certificate',
                  value: s.hasCertificate
                      ? 'Issued'
                      : 'Issued when the settlement is finalized',
                ),
                DetailField(label: 'Notes', value: s.notes),
              ],
            ),
          ),
          SettlementBreakdownCard(
            figures: s.figures,
            title: 'Source-based reconciliation',
            subtitle: s.status == SettlementStatusView.finalized
                ? 'Locked snapshot'
                : 'Snapshot saved with this draft',
          ),
          SettlementQuotationsCard(quotations: s.quotations),
        ],
      ),
    );
  }

  bool _canOfferReopen(SettlementViewData s) =>
      s.status == SettlementStatusView.finalized &&
      projectStatus == SettlementProjectStatusView.closed &&
      closedProject;

  static String? _dateTime(DateTime? utc) =>
      utc == null ? null : formatDateTime(utc);
}

class _StatusNotice extends StatelessWidget {
  const _StatusNotice({
    required this.settlement,
    required this.projectStatus,
    required this.closedProject,
  });

  final SettlementViewData settlement;
  final SettlementProjectStatusView? projectStatus;
  final bool closedProject;

  @override
  Widget build(BuildContext context) {
    return switch (settlement.status) {
      SettlementStatusView.draft => const Callout(
        message:
            'Draft snapshot. Finalizing re-computes it from the project '
            'ledger, locks it, issues the closing certificate and closes the '
            'project.',
        tone: CalloutTone.warning,
      ),
      SettlementStatusView.finalized => Callout(
        message: _finalizedMessage(),
      ),
      SettlementStatusView.superseded => const Callout(
        message:
            'A later draft replaced this snapshot. It is kept for history '
            'and cannot be finalized.',
      ),
      SettlementStatusView.unknown => const Callout(
        message:
            'This settlement has a status this app does not know. Update '
            'the app to act on it.',
        tone: CalloutTone.warning,
      ),
    };
  }

  String _finalizedMessage() {
    final status = projectStatus;
    if (status == null || status == SettlementProjectStatusView.unknown) {
      return 'Finalized. This snapshot is locked.';
    }
    if (status != SettlementProjectStatusView.closed) {
      return 'Finalized. The project has been reopened since; this snapshot '
          'stays locked.';
    }
    if (!closedProject) {
      return 'Finalized. A later settlement closed the project; reopen it '
          'from that settlement.';
    }
    return 'Finalized. The project is closed to new postings until an Owner '
        'reopens it with a reason, which is audited.';
  }
}
