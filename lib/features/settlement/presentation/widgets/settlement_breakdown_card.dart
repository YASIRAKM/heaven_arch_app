import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_figures_view_data.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_labels.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';

/// "Source-based reconciliation" (React `SettlementPreview`): the eligible
/// source groups and the server's results. Every figure is the server's;
/// nothing here adds them up, so a total can never be overwritten by hand.
class SettlementBreakdownCard extends StatelessWidget {
  const SettlementBreakdownCard({
    required this.figures,
    required this.title,
    this.subtitle,
    super.key,
  });

  final SettlementFiguresViewData figures;
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final f = figures;
    return SurfaceCard(
      title: title,
      subtitle: subtitle,
      footnote: f.rule,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _GroupHeading(text: 'Contract'),
          _Line(label: 'Approved quotations', amount: f.approvedQuotations),
          _Line(label: 'Approved variations', amount: f.approvedVariations),
          _Line(label: 'Contract value', amount: f.contractValue, total: true),
          const _GroupHeading(text: 'Received and settled'),
          _Line(label: 'Client advances received', amount: f.clientAdvances),
          _Line(
            label: 'Prior finalized settlements',
            amount: f.priorSettlements,
          ),
          _Line(
            label: 'Net amount',
            amount: f.netAmount,
            note: f.direction.label,
            total: true,
          ),
          const _GroupHeading(text: 'Project cost'),
          _Line(
            label: 'Posted bills, net of returns',
            amount: f.materialCostNet,
          ),
          _Line(label: 'Allocated labour', amount: f.laborAllocated),
          _Line(label: 'Site expenses', amount: f.siteExpenses),
          _Line(label: 'Vehicle costs', amount: f.vehicleCosts),
          _Line(
            label: 'Total project cost',
            amount: f.totalProjectCost,
            total: true,
          ),
          _Line(
            label: 'Project margin',
            amount: f.projectMargin,
            note: 'Contract value − total project cost',
            total: true,
          ),
        ],
      ),
    );
  }
}

class _GroupHeading extends StatelessWidget {
  const _GroupHeading({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
      color: scheme.surfaceContainerHigh,
      child: Semantics(
        header: true,
        child: Text(
          text.toUpperCase(),
          style: context.textTheme.labelSmall?.copyWith(
            color: scheme.onSurfaceVariant,
            letterSpacing: 0.6,
          ),
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({
    required this.label,
    required this.amount,
    this.note,
    this.total = false,
  });

  final String label;
  final Decimal amount;
  final String? note;
  final bool total;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final note = this.note;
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
                    label,
                    style:
                        (total
                                ? context.textTheme.labelLarge
                                : context.textTheme.bodySmall)
                            ?.copyWith(color: scheme.onSurface),
                  ),
                  if (note != null)
                    Text(
                      note,
                      style: context.textTheme.labelSmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
            Flexible(
              child: Text(
                formatMoney(amount),
                textAlign: TextAlign.right,
                style: AppTypography.amount.copyWith(
                  color: scheme.onSurface,
                  fontWeight: total ? FontWeight.w700 : FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
