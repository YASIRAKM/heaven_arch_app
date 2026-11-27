import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_enums.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger_entry.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger_period.dart';
import 'package:heavens_architecture/features/vendors/presentation/widgets/vendor_labels.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/empty_state.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:heavens_architecture/shared/widgets/module/module_page_frame.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Supplier statement: period, opening, increases, decreases, closing and the
/// dated entries with their running payable. Every figure is the server's.
class VendorStatementTab extends StatelessWidget {
  const VendorStatementTab({
    required this.ledger,
    required this.period,
    required this.onChangePeriod,
    required this.onClearPeriod,
    required this.onRetry,
    required this.onOpenBill,
    required this.onOpenProject,
    this.onOpenCashbook,
    super.key,
  });

  final AsyncValue<VendorLedger> ledger;
  final VendorLedgerPeriod period;
  final VoidCallback onChangePeriod;
  final VoidCallback onClearPeriod;
  final VoidCallback onRetry;
  final ValueChanged<String> onOpenBill;
  final ValueChanged<String> onOpenProject;
  final ValueChanged<VendorLedgerEntry>? onOpenCashbook;

  @override
  Widget build(BuildContext context) {
    final periodBar = _PeriodBar(
      period: period,
      onChange: onChangePeriod,
      onClear: onClearPeriod,
    );
    return AsyncValueView<VendorLedger>(
      value: ledger,
      onRetry: onRetry,
      loadingMessage: 'Loading statement',
      errorTitle: 'Could not load the statement',
      data: (context, ledger, status) {
        final entries = ledger.entries;
        final error = status.error;
        final header = [
          if (status.isRefreshing)
            const LinearProgressIndicator(
              minHeight: 2,
              semanticsLabel: 'Refreshing',
            ),
          if (error != null)
            Callout(
              message: asyncErrorMessage(error),
              tone: CalloutTone.danger,
            ),
          periodBar,
          _Summary(ledger: ledger),
          if (entries.isEmpty)
            const EmptyState(
              title: 'No entries in this period',
              message:
                  'The opening and closing payable above still apply. Pick '
                  'another period to see more.',
            ),
        ];
        final gap = ModulePageSpacing.gap(context.screenSizeClass);
        return ListView.builder(
          key: const ValueKey('vendor-statement-list'),
          primary: true,
          padding: EdgeInsets.only(top: gap, bottom: gap),
          itemCount: header.length + entries.length,
          itemBuilder: (context, index) {
            if (index < header.length) {
              return Padding(
                padding: EdgeInsets.only(bottom: gap),
                child: header[index],
              );
            }
            final entry = entries[index - header.length];
            return Padding(
              key: ValueKey(entry.id),
              padding: const EdgeInsets.only(bottom: 8),
              child: _EntryTile(
                entry: entry,
                onOpenBill: onOpenBill,
                onOpenProject: onOpenProject,
                onOpenCashbook: onOpenCashbook,
              ),
            );
          },
        );
      },
    );
  }
}

class _PeriodBar extends StatelessWidget {
  const _PeriodBar({
    required this.period,
    required this.onChange,
    required this.onClear,
  });

  final VendorLedgerPeriod period;
  final VoidCallback onChange;
  final VoidCallback onClear;

  String get _label {
    final from = period.from;
    final to = period.to;
    if (from == null && to == null) return 'All dates';
    if (from == null) return 'Up to ${formatDate(to!)}';
    if (to == null) return 'From ${formatDate(from)}';
    return '${formatDate(from)} – ${formatDate(to)}';
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          'Statement period: $_label',
          style: context.textTheme.titleSmall,
        ),
        OutlinedButton.icon(
          onPressed: onChange,
          icon: const Icon(LucideIcons.calendarRange, size: 16),
          label: const Text('Change period'),
        ),
        if (!period.isAllDates)
          TextButton(onPressed: onClear, child: const Text('All dates')),
      ],
    );
  }
}

class _Summary extends StatelessWidget {
  const _Summary({required this.ledger});

  final VendorLedger ledger;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      title: 'Supplier statement',
      subtitle: 'Closing = opening + increases − decreases',
      footnote: ledger.signConvention,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: MetricGrid(
          metrics: [
            MetricData(
              label: 'Opening payable',
              value: formatMoney(ledger.openingPayable),
              icon: LucideIcons.wallet,
            ),
            MetricData(
              label: 'Increases',
              value: formatMoney(ledger.credits),
              note: 'Opening balance and posted bills',
              icon: LucideIcons.arrowUpRight,
            ),
            MetricData(
              label: 'Decreases',
              value: formatMoney(ledger.debits),
              note: 'Payments and returns',
              icon: LucideIcons.arrowDownRight,
            ),
            MetricData(
              label: 'Closing payable',
              value: formatMoney(ledger.closingPayable),
              icon: LucideIcons.receipt,
            ),
          ],
        ),
      ),
    );
  }
}

class _EntryTile extends StatelessWidget {
  const _EntryTile({
    required this.entry,
    required this.onOpenBill,
    required this.onOpenProject,
    this.onOpenCashbook,
  });

  final VendorLedgerEntry entry;
  final ValueChanged<String> onOpenBill;
  final ValueChanged<String> onOpenProject;
  final ValueChanged<VendorLedgerEntry>? onOpenCashbook;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final wide = context.screenSizeClass == ScreenSize.expanded;
    final projectId = entry.projectId;
    final openCashbook = onOpenCashbook;
    final links = [
      if (entry.isBillSource)
        TextButton(
          onPressed: () => onOpenBill(entry.sourceId),
          child: const Text('Open bill'),
        ),
      if (entry.isPaymentSource && openCashbook != null)
        TextButton(
          onPressed: () => openCashbook(entry),
          child: const Text('View in cashbook'),
        ),
      if (projectId != null)
        TextButton(
          onPressed: () => onOpenProject(projectId),
          child: const Text('Open project'),
        ),
    ];
    final details = _EntryDetails(entry: entry);
    final amounts = _EntryAmounts(entry: entry, alignEnd: wide);
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: scheme.outlineVariant),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8,
          children: [
            if (wide)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 16,
                children: [
                  Expanded(flex: 3, child: details),
                  Expanded(flex: 2, child: amounts),
                ],
              )
            else ...[
              details,
              amounts,
            ],
            if (links.isNotEmpty) Wrap(spacing: 4, children: links),
          ],
        ),
      ),
    );
  }
}

class _EntryDetails extends StatelessWidget {
  const _EntryDetails({required this.entry});

  final VendorLedgerEntry entry;

  @override
  Widget build(BuildContext context) {
    final muted = context.textTheme.bodySmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        Text(
          '${formatDate(entry.entryDate)} · ${entry.kind.label}',
          style: muted,
        ),
        Text(entry.description, style: context.textTheme.bodyMedium),
        if (entry.isReversed || entry.reversesEntryId != null)
          Wrap(
            spacing: 6,
            children: [
              if (entry.isReversed)
                const StatusBadge(label: 'Reversed', tone: StatusTone.warning),
              if (entry.reversesEntryId != null)
                const StatusBadge(
                  label: 'Reverses an earlier entry',
                  tone: StatusTone.info,
                ),
            ],
          ),
      ],
    );
  }
}

class _EntryAmounts extends StatelessWidget {
  const _EntryAmounts({required this.entry, required this.alignEnd});

  final VendorLedgerEntry entry;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    final (label, signed) = switch (entry.direction) {
      LedgerDirection.credit => ('Increase', entry.amount),
      LedgerDirection.debit => ('Decrease', -entry.amount),
      LedgerDirection.unknown => ('Amount', entry.amount),
    };
    final muted = context.textTheme.bodySmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    return Column(
      crossAxisAlignment: alignEnd
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      spacing: 2,
      children: [
        Text(
          '$label ${formatMoney(signed, signed: signed != Decimal.zero)}',
          style: AppTypography.amount,
        ),
        Text(
          'Running payable ${formatMoney(entry.runningPayable)}',
          style: muted,
        ),
      ],
    );
  }
}
