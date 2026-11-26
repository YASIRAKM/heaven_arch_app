import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_labels.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_view_data.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Every saved settlement of one project, newest version first, each opening
/// its detail (API `GET /projects/{id}/settlements`).
class SettlementHistoryCard extends StatelessWidget {
  const SettlementHistoryCard({
    required this.settlements,
    required this.onOpen,
    this.onRetry,
    super.key,
  });

  final AsyncValue<List<SettlementViewData>> settlements;
  final ValueChanged<SettlementViewData> onOpen;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final value = settlements;
    final retry = onRetry;
    final Widget body;
    if (value.hasValue) {
      final items = value.requireValue;
      body = items.isEmpty
          ? Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'No settlement saved yet. Save a draft to keep a snapshot of '
                'the reconciliation.',
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (value.isLoading)
                  const LinearProgressIndicator(
                    minHeight: 2,
                    semanticsLabel: 'Refreshing settlements',
                  ),
                for (final settlement in items)
                  _HistoryRow(
                    key: ValueKey(settlement.id),
                    settlement: settlement,
                    onOpen: () => onOpen(settlement),
                  ),
              ],
            );
    } else if (value.hasError) {
      body = Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          spacing: 6,
          children: [
            Callout(
              message: asyncErrorMessage(value.error),
              tone: CalloutTone.danger,
            ),
            if (retry != null && isRetryable(value.error))
              TextButton(onPressed: retry, child: const Text('Try again')),
          ],
        ),
      );
    } else {
      body = const Padding(
        padding: EdgeInsets.all(16),
        child: LinearProgressIndicator(semanticsLabel: 'Loading settlements'),
      );
    }
    return SurfaceCard(
      title: 'Settlement history',
      subtitle: 'Saved snapshots, newest first',
      child: body,
    );
  }
}

class _HistoryRow extends StatelessWidget {
  const _HistoryRow({
    required this.settlement,
    required this.onOpen,
    super.key,
  });

  final SettlementViewData settlement;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final s = settlement;
    return InkWell(
      onTap: onOpen,
      child: Container(
        constraints: const BoxConstraints(minHeight: 48),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: scheme.outlineVariant)),
        ),
        child: MergeSemantics(
          child: Row(
            spacing: 12,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    Text(
                      '${s.displayNumber} · v${s.version}',
                      style: context.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        StatusBadge(label: s.status.label, tone: s.status.tone),
                        Text(
                          formatDate(s.settlementDate),
                          style: context.textTheme.labelSmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  spacing: 2,
                  children: [
                    Text(
                      formatMoney(s.figures.netAmount),
                      textAlign: TextAlign.right,
                      style: AppTypography.amount.copyWith(
                        color: scheme.onSurface,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      s.figures.direction.label,
                      textAlign: TextAlign.right,
                      style: context.textTheme.labelSmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              ExcludeSemantics(
                child: Icon(
                  LucideIcons.chevronRight,
                  size: 16,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
