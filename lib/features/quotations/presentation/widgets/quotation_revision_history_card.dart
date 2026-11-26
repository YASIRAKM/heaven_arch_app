import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_summary.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_labels.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

/// Every version of this quotation with its amount and the change from the
/// version before (UX §4.8: preserve revisions and before/after amounts;
/// never overwrite the original total).
///
/// It sits inside the detail page's scroll view, so its states are drawn
/// inline rather than with the full-height state widgets.
class QuotationRevisionHistoryCard extends StatelessWidget {
  const QuotationRevisionHistoryCard({
    required this.currentId,
    required this.revisions,
    required this.onOpen,
    this.onRetry,
    super.key,
  });

  final String currentId;

  /// Oldest first.
  final AsyncValue<List<QuotationSummary>> revisions;
  final ValueChanged<String> onOpen;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      title: 'Revision history',
      subtitle: 'Earlier revisions are kept',
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: _HistoryBody(card: this),
      ),
    );
  }
}

class _HistoryBody extends StatelessWidget {
  const _HistoryBody({required this.card});

  final QuotationRevisionHistoryCard card;

  @override
  Widget build(BuildContext context) {
    final revisions = card.revisions;
    if (revisions.hasValue) {
      final rows = revisions.requireValue;
      if (rows.isEmpty) {
        return const Padding(
          padding: EdgeInsets.all(16),
          child: Text('No other revisions.'),
        );
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (index, row) in rows.indexed)
            _RevisionTile(
              key: ValueKey(row.id),
              row: row,
              previous: index == 0 ? null : rows[index - 1],
              isCurrent: row.id == card.currentId,
              onOpen: card.onOpen,
            ),
        ],
      );
    }
    if (revisions.hasError) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            Callout(
              message: asyncErrorMessage(revisions.error),
              tone: CalloutTone.danger,
            ),
            if (card.onRetry != null && isRetryable(revisions.error))
              OutlinedButton(
                onPressed: card.onRetry,
                child: const Text('Try again'),
              ),
          ],
        ),
      );
    }
    return const Padding(
      padding: EdgeInsets.all(16),
      child: LinearProgressIndicator(semanticsLabel: 'Loading revisions'),
    );
  }
}

class _RevisionTile extends StatelessWidget {
  const _RevisionTile({
    required this.row,
    required this.previous,
    required this.isCurrent,
    required this.onOpen,
    super.key,
  });

  final QuotationSummary row;
  final QuotationSummary? previous;
  final bool isCurrent;
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final previous = this.previous;
    final delta = previous == null
        ? null
        : formatMoney(
            row.grandTotal - previous.grandTotal,
            signed: true,
            omitZeroPaise: true,
          );
    final change = previous == null
        ? 'Original revision'
        : 'Change from v${previous.version}: $delta';
    final amount = formatMoney(row.grandTotal, omitZeroPaise: true);
    return InkWell(
      onTap: isCurrent ? null : () => onOpen(row.id),
      child: Container(
        constraints: const BoxConstraints(minHeight: 48),
        color: isCurrent ? scheme.surfaceContainerHigh : null,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 6,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'v${row.version} · $amount'
                  '${isCurrent ? ' (this revision)' : ''}',
                  style: context.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${formatDate(row.quotationDate)} · $change',
                  style: context.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            StatusBadge(label: row.status.label, tone: row.status.tone),
          ],
        ),
      ),
    );
  }
}
