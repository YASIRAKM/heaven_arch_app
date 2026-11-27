import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_totals_preview.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';

/// Builder totals while editing: labour, construction materials, Design &
/// Permissions fees and grand total. Labelled as a preview, because the
/// server recalculates and rounds on save (UX §7 "Quotation totals").
class QuotationBuilderTotals extends StatelessWidget {
  const QuotationBuilderTotals({required this.totals, super.key});

  final QuotationTotalsPreview totals;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 6,
        children: [
          Text(
            'Totals preview · the server recalculates on save',
            style: context.textTheme.labelMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          _Row(label: 'Labour subtotal', amount: totals.totalLabor),
          _Row(
            label: 'Material subtotal',
            amount: totals.constructionMaterialSubtotal,
          ),
          _Row(label: 'Design & Permissions fees', amount: totals.designFees),
          _Row(label: 'Grand total', amount: totals.grandTotal, strong: true),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.amount, this.strong = false});

  final String label;
  final Decimal amount;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final weight = strong ? FontWeight.w700 : FontWeight.w500;
    final labelText = Text(
      label,
      style: context.textTheme.bodyMedium?.copyWith(fontWeight: weight),
    );
    final amountText = Text(
      formatMoney(amount),
      style: AppTypography.amount.copyWith(
        fontWeight: weight,
        color: context.colorScheme.onSurface,
      ),
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        final scaledThreshold = MediaQuery.textScalerOf(context).scale(220);
        if (constraints.maxWidth < scaledThreshold) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 2,
            children: [
              labelText,
              Align(alignment: Alignment.centerRight, child: amountText),
            ],
          );
        }
        return Row(
          spacing: 12,
          children: [
            Expanded(child: labelText),
            amountText,
          ],
        );
      },
    );
  }
}
