import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_ledger.dart';
import 'package:heavens_architecture/features/projects/presentation/widgets/inline_async.dart';
import 'package:heavens_architecture/features/projects/presentation/widgets/ledger_entry_tile.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_page_frame.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The project credit/debit ledger for an optional date range: opening,
/// credits, debits and closing from the server, then every entry with its
/// running balance. Corrections are reversal entries; nothing here edits.
class LedgerTabView extends StatelessWidget {
  const LedgerTabView({
    required this.ledger,
    required this.onRangeChanged,
    required this.onRetry,
    required this.onExport,
    required this.onOpenStatement,
    this.from,
    this.to,
    super.key,
  });

  final AsyncValue<ProjectLedger> ledger;
  final DateTime? from;
  final DateTime? to;

  /// Called with the new range (date-only values, either may be null).
  final void Function(DateTime? from, DateTime? to) onRangeChanged;
  final VoidCallback onRetry;

  /// Exports the project statement for this range (`POST /exports`).
  final VoidCallback onExport;

  /// Opens the project statement in Reports, filtered to this project.
  final VoidCallback onOpenStatement;

  @override
  Widget build(BuildContext context) {
    return ModuleSectionList(
      children: [
        _RangeBar(from: from, to: to, onChanged: onRangeChanged),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ModuleActionButton(
              action: ModuleAction(
                label: 'Export',
                icon: LucideIcons.download,
                onPressed: onExport,
              ),
            ),
            ModuleActionButton(
              action: ModuleAction(
                label: 'Statement in Reports',
                icon: LucideIcons.externalLink,
                emphasis: ModuleActionEmphasis.quiet,
                onPressed: onOpenStatement,
              ),
            ),
          ],
        ),
        InlineAsync<ProjectLedger>(
          value: ledger,
          onRetry: onRetry,
          loadingMessage: 'Loading ledger',
          data: (context, l) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16,
            children: [
              MetricGrid(
                metrics: [
                  MetricData(
                    label: 'Opening',
                    value: formatMoneyCompact(l.opening),
                    icon: LucideIcons.history,
                  ),
                  MetricData(
                    label: 'Credits',
                    value: formatMoneyCompact(l.credits),
                    icon: LucideIcons.arrowUpRight,
                    tone: MetricTone.positive,
                  ),
                  MetricData(
                    label: 'Debits',
                    value: formatMoneyCompact(l.debits),
                    icon: LucideIcons.arrowDownRight,
                  ),
                  MetricData(
                    label: 'Closing',
                    value: formatMoneyCompact(l.closing),
                    note: 'Remaining project credit',
                    icon: LucideIcons.walletCards,
                  ),
                ],
              ),
              Callout(message: l.signConvention),
              SurfaceCard(
                title: 'Project credit / debit ledger',
                subtitle: '${l.entries.length} entries · oldest first',
                footnote:
                    'Corrections are audited reversal entries; entries are '
                    'never edited or deleted.',
                child: l.entries.isEmpty
                    ? const InlineMessage(
                        title: 'No entries in this range',
                        message: 'Change the dates or clear them to see all.',
                      )
                    : Column(
                        children: [
                          for (final e in l.entries)
                            LedgerEntryTile(key: ValueKey(e.id), entry: e),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RangeBar extends StatelessWidget {
  const _RangeBar({
    required this.from,
    required this.to,
    required this.onChanged,
  });

  final DateTime? from;
  final DateTime? to;
  final void Function(DateTime? from, DateTime? to) onChanged;

  Future<DateTime?> _pick(BuildContext context, DateTime? initial) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: initial ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100, 12, 31),
    );
    return picked == null ? null : DateOnly.from(picked);
  }

  @override
  Widget build(BuildContext context) {
    final from = this.from;
    final to = this.to;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        OutlinedButton.icon(
          onPressed: () async {
            final picked = await _pick(context, from);
            if (picked != null) onChanged(picked, to);
          },
          icon: const Icon(LucideIcons.calendarDays, size: 15),
          label: Text(
            from == null ? 'From: start' : 'From ${formatDate(from)}',
          ),
        ),
        OutlinedButton.icon(
          onPressed: () async {
            final picked = await _pick(context, to);
            if (picked != null) onChanged(from, picked);
          },
          icon: const Icon(LucideIcons.calendarDays, size: 15),
          label: Text(to == null ? 'To: today' : 'To ${formatDate(to)}'),
        ),
        if (from != null || to != null)
          TextButton(
            onPressed: () => onChanged(null, null),
            child: const Text('All dates'),
          ),
      ],
    );
  }
}
