import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_line.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_labels.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';

/// The saved cost structure (React `QuotationPreview` phase table and summary,
/// with real server figures): numbered phases and lines with labour and
/// material, phase subtotals, then labour, material, Design & Permissions fees
/// and the grand total. One quotation has a bounded number of lines.
class QuotationPhasesCard extends StatelessWidget {
  const QuotationPhasesCard({required this.quotation, super.key});

  final Quotation quotation;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      title: 'Cost structure',
      subtitle: 'Revision v${quotation.version} · calculated by the server',
      footnote:
          'Approval adds approved quotation credit to the project. It does '
          'not record a cash receipt.',
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide =
              constraints.maxWidth >=
              MediaQuery.textScalerOf(context).scale(640);
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 14,
              children: [
                if (quotation.phases.isEmpty)
                  Text(
                    'This quotation has no phases.',
                    style: context.textTheme.bodyMedium,
                  ),
                for (final (index, phase) in quotation.phases.indexed)
                  _PhaseBlock(number: index + 1, phase: phase, wide: wide),
                const Divider(height: 1),
                _Totals(quotation: quotation),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _PhaseBlock extends StatelessWidget {
  const _PhaseBlock({
    required this.number,
    required this.phase,
    required this.wide,
  });

  final int number;
  final QuotationPhase phase;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final heading = '${number.toString().padLeft(2, '0')} · ${phase.name}';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    heading,
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    phase.kind.label,
                    style: context.textTheme.labelSmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              formatMoney(phase.subtotal, omitZeroPaise: true),
              style: AppTypography.amount.copyWith(
                fontWeight: FontWeight.w700,
                color: scheme.onSurface,
              ),
            ),
          ],
        ),
        for (final line in phase.lines) _LineRow(line: line, wide: wide),
      ],
    );
  }
}

class _LineRow extends StatelessWidget {
  const _LineRow({required this.line, required this.wide});

  final QuotationLine line;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final muted = context.textTheme.bodySmall?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    final amount = AppTypography.amount.copyWith(color: scheme.onSurface);
    final label = line.itemNo.isEmpty
        ? line.description
        : '${line.itemNo}  ${line.description}';
    final labor =
        'Labour ${formatMoney(line.laborAmount, omitZeroPaise: true)}';
    final material =
        'Material ${formatMoney(line.materialAmount, omitZeroPaise: true)}';
    final total = formatMoney(line.lineTotal, omitZeroPaise: true);
    if (!wide) {
      return Padding(
        padding: const EdgeInsets.only(left: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: context.textTheme.bodyMedium),
            Text('$labor · $material · Total $total', style: muted),
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Row(
        spacing: 12,
        children: [
          Expanded(child: Text(label, style: context.textTheme.bodyMedium)),
          SizedBox(width: 150, child: Text(labor, style: muted)),
          SizedBox(width: 150, child: Text(material, style: muted)),
          SizedBox(
            width: 110,
            child: Text(total, style: amount, textAlign: TextAlign.right),
          ),
        ],
      ),
    );
  }
}

class _Totals extends StatelessWidget {
  const _Totals({required this.quotation});

  final Quotation quotation;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 6,
      children: [
        _AmountRow(
          label: 'Labour subtotal',
          amount: formatMoney(quotation.totalLabor),
        ),
        _AmountRow(
          label: 'Material subtotal',
          amount: formatMoney(quotation.constructionMaterialSubtotal),
        ),
        _AmountRow(
          label: 'Design & Permissions fees',
          amount: formatMoney(quotation.designFees),
        ),
        _AmountRow(
          label: 'Grand total · v${quotation.version}',
          amount: formatMoney(quotation.grandTotal),
          emphasized: true,
        ),
      ],
    );
  }
}

class _AmountRow extends StatelessWidget {
  const _AmountRow({
    required this.label,
    required this.amount,
    this.emphasized = false,
  });

  final String label;
  final String amount;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final weight = emphasized ? FontWeight.w700 : FontWeight.w500;
    return Row(
      spacing: 12,
      children: [
        Expanded(
          child: Text(
            label,
            style: context.textTheme.bodyMedium?.copyWith(fontWeight: weight),
          ),
        ),
        Text(
          amount,
          style: AppTypography.amount.copyWith(
            fontWeight: weight,
            color: context.colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}
