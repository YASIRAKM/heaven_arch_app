import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_layout.dart';
import 'package:heavens_architecture/app/theme/app_tokens.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_labels.dart';
import 'package:heavens_architecture/features/payroll/presentation/widgets/payroll_amount_text.dart';
import 'package:heavens_architecture/features/payroll/presentation/widgets/payroll_flow_steps.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The React `PayrollPreview` flow panel, fed by the latest run from the
/// server: the week, its totals, the lifecycle steps and what approval does.
///
/// The prototype's per-day strip is left out: a run carries attendance ids,
/// not per-day units.
class PayrollSnapshotPanel extends StatelessWidget {
  const PayrollSnapshotPanel({required this.run, this.onOpen, super.key});

  final PayrollRun run;
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final onOpen = this.onOpen;
    return SurfaceCard(
      title: switch (run.status) {
        PayrollRunStatus.draft => 'Review before approval',
        PayrollRunStatus.approved => 'Approved, payments to record',
        PayrollRunStatus.paid => 'Paid snapshot',
        PayrollRunStatus.cancelled => 'Cancelled run',
        PayrollRunStatus.unknown => 'Latest run',
      },
      subtitle:
          'Weekly snapshot · ${PayrollFormat.week(run.weekStart, run.weekEnd)}',
      trailing: StatusBadge(
        label: '${run.status.label} · ${run.paymentCount} employees',
        tone: run.status.tone,
      ),
      footnote:
          'Approval is not a payout. Each payment marked paid records its own '
          'cashbook outflow and debits its labour to the projects worked.',
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            _Totals(run: run),
            const _SnapshotNote(),
            PayrollFlowSteps(status: run.status),
            if (onOpen != null)
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: onOpen,
                  icon: const Icon(LucideIcons.arrowRight, size: 16),
                  label: const Text('Review this run'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Totals extends StatelessWidget {
  const _Totals({required this.run});

  final PayrollRun run;

  @override
  Widget build(BuildContext context) {
    final tiles = [
      _Tile(label: 'Regular pay', amount: run.totalRegularPay),
      _Tile(label: 'Overtime pay', amount: run.totalOtPay),
      _Tile(
        label: 'Advances / deductions',
        amount: run.totalAdvances + run.totalDeductions,
        negate: true,
      ),
      _Tile(label: 'Net pay', amount: run.totalNetPay, highlight: true),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = 8.0;
        final columns = constraints.maxWidth >= 640
            ? 4
            : (constraints.maxWidth >= 300 ? 2 : 1);
        final width = (constraints.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final tile in tiles) SizedBox(width: width, child: tile),
          ],
        );
      },
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.label,
    required this.amount,
    this.negate = false,
    this.highlight = false,
  });

  final String label;
  final Decimal amount;
  final bool negate;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: highlight ? context.tokens.surfaceSelected : null,
        border: Border.all(
          color: highlight ? scheme.primary : scheme.outlineVariant,
        ),
        borderRadius: BorderRadius.circular(AppLayout.radiusControl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 5,
        children: [
          Text(
            label,
            style: context.textTheme.labelSmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          PayrollAmountText(amount, negate: negate, emphasize: highlight),
        ],
      ),
    );
  }
}

class _SnapshotNote extends StatelessWidget {
  const _SnapshotNote();

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Icon(LucideIcons.shieldCheck, size: 14, color: scheme.primary),
        Expanded(
          child: Text(
            'The snapshot keeps the attendance and wage values used when it '
            'was generated. Wage changes never recalculate it. Correct '
            'attendance in Operations while the run is a draft.',
            style: context.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}
