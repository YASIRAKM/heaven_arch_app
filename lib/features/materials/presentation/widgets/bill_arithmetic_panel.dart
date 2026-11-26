import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/materials/domain/calculations/bill_totals_preview.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';

/// gross + freight + loading + other charges − returns + adjustment
/// ± rounding = net, shown line by line so the arithmetic is visible.
class BillArithmeticPanel extends StatelessWidget {
  const BillArithmeticPanel({
    required this.totals,
    required this.caption,
    super.key,
  });

  final BillTotalsPreview totals;

  /// Says whose figures these are, such as "Preview. The server calculates
  /// the saved total."
  final String caption;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Semantics(
      container: true,
      label: 'Bill arithmetic',
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 6,
          children: [
            _AmountRow(
              label: 'Gross · source lines',
              amount: totals.grossAmount,
            ),
            _AmountRow(label: 'Freight', amount: totals.freight, signed: true),
            _AmountRow(label: 'Loading', amount: totals.loading, signed: true),
            _AmountRow(
              label: 'Other charges',
              amount: totals.otherCharges,
              signed: true,
            ),
            _AmountRow(
              label: 'Returns',
              amount: -totals.returnTotal,
              signed: true,
            ),
            _AmountRow(
              label: 'Other adjustment',
              amount: totals.otherAdjustment,
              signed: true,
            ),
            _AmountRow(
              label: 'Rounding',
              amount: totals.rounding,
              signed: true,
            ),
            Divider(height: 8, color: scheme.outlineVariant),
            _AmountRow(
              label: 'Net amount',
              amount: totals.netAmount,
              total: true,
            ),
            Text(
              caption,
              style: context.textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AmountRow extends StatelessWidget {
  const _AmountRow({
    required this.label,
    required this.amount,
    this.signed = false,
    this.total = false,
  });

  final String label;
  final Decimal amount;
  final bool signed;
  final bool total;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return MergeSemantics(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Expanded(
            child: Text(
              label,
              style: context.textTheme.bodySmall?.copyWith(
                color: total ? scheme.onSurface : scheme.onSurfaceVariant,
                fontWeight: total ? FontWeight.w700 : null,
              ),
            ),
          ),
          Flexible(
            child: Text(
              formatMoney(amount, signed: signed),
              textAlign: TextAlign.right,
              style: AppTypography.amount.copyWith(
                color: scheme.onSurface,
                fontWeight: total ? FontWeight.w700 : FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
