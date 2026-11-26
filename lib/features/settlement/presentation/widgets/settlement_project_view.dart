import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_labels.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_view_data.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_view_data.dart';
import 'package:heavens_architecture/features/settlement/presentation/widgets/settlement_breakdown_card.dart';
import 'package:heavens_architecture/features/settlement/presentation/widgets/settlement_history_card.dart';
import 'package:heavens_architecture/features/settlement/presentation/widgets/settlement_metrics.dart';
import 'package:heavens_architecture/features/settlement/presentation/widgets/settlement_quotations_card.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:heavens_architecture/shared/widgets/module/record_detail_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// One project's settlement: read-only project context, the live
/// reconciliation preview (nothing saved), the included quotations and the
/// saved snapshots (UX §4.15 "project-scoped reconciliation").
class SettlementProjectView extends StatelessWidget {
  const SettlementProjectView({
    required this.project,
    required this.preview,
    required this.settlements,
    required this.onOpenSettlement,
    this.onStartSettlement,
    this.startDisabledReason,
    this.returnContext,
    this.onReturn,
    this.onBack,
    this.onRetry,
    this.onRetryPreview,
    this.onRetrySettlements,
    super.key,
  });

  final AsyncValue<SettlementProjectViewData> project;

  /// The live calculation from the project ledger.
  final AsyncValue<SettlementViewData> preview;
  final AsyncValue<List<SettlementViewData>> settlements;
  final ValueChanged<SettlementViewData> onOpenSettlement;

  /// Saves a draft snapshot; null disables it with [startDisabledReason].
  final VoidCallback? onStartSettlement;
  final String? startDisabledReason;
  final ReturnContext? returnContext;
  final VoidCallback? onReturn;

  /// Offered when the project is missing or not accessible.
  final VoidCallback? onBack;
  final VoidCallback? onRetry;
  final VoidCallback? onRetryPreview;
  final VoidCallback? onRetrySettlements;

  @override
  Widget build(BuildContext context) {
    return RecordDetailScaffold<SettlementProjectViewData>(
      record: project,
      onRetry: onRetry,
      onBack: onBack,
      backLabel: 'Back to settlements',
      builder: (context, project, status) {
        final figures = preview.value?.figures;
        return RecordDetailLayout(
          eyebrow: 'Final settlement · ${project.clientName}',
          title: project.name,
          subtitle: project.place,
          icon: LucideIcons.clipboardCheck,
          status: StatusBadge(
            label: project.status.label,
            tone: project.status.tone,
          ),
          isRefreshing: status.isRefreshing,
          refreshError: status.error == null
              ? null
              : asyncErrorMessage(status.error),
          returnContext: returnContext,
          onReturn: onReturn,
          actions: [
            ModuleAction(
              label: 'Start settlement',
              icon: LucideIcons.plus,
              emphasis: ModuleActionEmphasis.primary,
              onPressed: onStartSettlement,
              disabledReason: startDisabledReason,
            ),
          ],
          metrics: figures == null ? const [] : settlementMetrics(figures),
          notices: [
            if (project.isClosed)
              const Callout(
                message:
                    'This project is closed by a finalized settlement. New '
                    'postings and settlements are blocked until an Owner '
                    'reopens it from that settlement.',
                tone: CalloutTone.warning,
              )
            else
              const Callout(
                message:
                    'Before saving: exclude drafts, resolve unreviewed sources '
                    'in their own modules, and keep client cash receipts '
                    'distinct from quotation credit and vendor payable.',
              ),
          ],
          sections: [
            _PreviewSection(preview: preview, onRetry: onRetryPreview),
            SettlementHistoryCard(
              settlements: settlements,
              onOpen: onOpenSettlement,
              onRetry: onRetrySettlements,
            ),
          ],
        );
      },
    );
  }
}

class _PreviewSection extends StatelessWidget {
  const _PreviewSection({required this.preview, required this.onRetry});

  final AsyncValue<SettlementViewData> preview;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final value = preview;
    if (value.hasValue) {
      final data = value.requireValue;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          SettlementBreakdownCard(
            figures: data.figures,
            title: 'Live reconciliation preview',
            subtitle:
                'Calculated now from the project ledger · nothing is saved',
          ),
          SettlementQuotationsCard(quotations: data.quotations),
        ],
      );
    }
    final retry = onRetry;
    return SurfaceCard(
      title: 'Live reconciliation preview',
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: value.hasError
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                spacing: 6,
                children: [
                  Callout(
                    message: asyncErrorMessage(value.error),
                    tone: CalloutTone.danger,
                  ),
                  if (retry != null && isRetryable(value.error))
                    TextButton(
                      onPressed: retry,
                      child: const Text('Try again'),
                    ),
                ],
              )
            : const LinearProgressIndicator(
                semanticsLabel: 'Calculating settlement preview',
              ),
      ),
    );
  }
}
