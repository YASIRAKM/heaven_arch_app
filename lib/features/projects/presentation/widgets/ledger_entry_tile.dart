import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_ledger.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/projects/project_labels.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

/// One project ledger entry: date, source description, kind, the signed
/// amount (credit +, debit −) and the server's running balance. Direction is
/// stated in text, never by colour alone.
class LedgerEntryTile extends StatelessWidget {
  const LedgerEntryTile({
    required this.entry,
    this.showRunningBalance = true,
    super.key,
  });

  final ProjectLedgerEntry entry;
  final bool showRunningBalance;

  @override
  Widget build(BuildContext context) {
    final muted = context.textTheme.bodySmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    final isDebit = entry.direction == LedgerDirection.debit;
    final amount = isDebit ? -entry.amount : entry.amount;
    final amountStyle = (context.textTheme.bodyMedium ?? const TextStyle())
        .merge(AppTypography.amount);
    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Text(entry.description, style: context.textTheme.bodyMedium),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(formatDate(entry.entryDate), style: muted),
                      Text(
                        '${entry.direction.label} · ${entry.kind.label}',
                        style: muted,
                      ),
                      if (entry.isReversed)
                        const StatusBadge(
                          label: 'Reversed',
                          tone: StatusTone.neutral,
                        ),
                      if (entry.reversesEntryId != null)
                        const StatusBadge(
                          label: 'Reversal entry',
                          tone: StatusTone.neutral,
                        ),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: 4,
              children: [
                Text(formatMoney(amount, signed: true), style: amountStyle),
                if (showRunningBalance)
                  Text(
                    'Balance ${formatMoney(entry.runningBalance)}',
                    style: muted,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
