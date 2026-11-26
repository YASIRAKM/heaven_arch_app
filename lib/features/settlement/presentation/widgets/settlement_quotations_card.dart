import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_quotation_view_data.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';

/// The approved quotations and variations a settlement includes, with their
/// number, revision, date, status and amount (UX §10 settlement checklist).
class SettlementQuotationsCard extends StatelessWidget {
  const SettlementQuotationsCard({required this.quotations, super.key});

  final List<SettlementQuotationViewData> quotations;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      title: 'Quotations and variations',
      subtitle: 'Approved sources included in the contract value',
      child: quotations.isEmpty
          ? Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'No approved quotation or variation yet. Only approved '
                'quotations count towards a settlement; approve them under '
                'Quotations first.',
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final quotation in quotations)
                  _QuotationRow(
                    key: ValueKey(quotation.id),
                    quotation: quotation,
                  ),
              ],
            ),
    );
  }
}

class _QuotationRow extends StatelessWidget {
  const _QuotationRow({required this.quotation, super.key});

  final SettlementQuotationViewData quotation;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final q = quotation;
    final kind = q.isVariation ? 'Variation' : 'Quotation';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: scheme.outlineVariant)),
      ),
      child: MergeSemantics(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text(
                    q.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '${q.quotationNumber} · v${q.version} · $kind · '
                    '${formatDate(q.quotationDate)} · ${q.statusLabel}',
                    style: context.textTheme.labelSmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Flexible(
              child: Text(
                formatMoney(q.grandTotal),
                textAlign: TextAlign.right,
                style: AppTypography.amount.copyWith(color: scheme.onSurface),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
