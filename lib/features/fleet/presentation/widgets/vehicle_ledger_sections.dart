import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_enums.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_ledger.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_transaction.dart';
import 'package:heavens_architecture/features/fleet/presentation/fleet_labels.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/load_notice.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Income, costs and margin for the period, with expenses by category.
/// All figures are the server's; nothing is summed here.
class VehiclePeriodSummaryCard extends StatelessWidget {
  const VehiclePeriodSummaryCard({
    required this.ledger,
    required this.onRetry,
    required this.onChangePeriod,
    super.key,
  });

  final AsyncValue<VehicleLedger> ledger;
  final VoidCallback onRetry;
  final VoidCallback onChangePeriod;

  @override
  Widget build(BuildContext context) {
    final data = ledger.value;
    return SurfaceCard(
      title: 'Period summary',
      subtitle: data == null
          ? null
          : '${formatDate(data.from)} – ${formatDate(data.to)}',
      footnote:
          'Margin = income − vehicle costs. Vehicle-level only: not project '
          'credit, cash balance or company profit and loss.',
      trailing: TextButton.icon(
        onPressed: onChangePeriod,
        icon: const Icon(LucideIcons.calendarDays, size: 16),
        label: const Text('Change period'),
      ),
      child: _LedgerState(
        ledger: ledger,
        onRetry: onRetry,
        builder: (ledger) => DetailFieldList(
          fields: [
            DetailField(
              label: 'Income',
              child: _Amount(text: formatMoney(ledger.income)),
            ),
            DetailField(
              label: 'Costs',
              child: _Amount(text: formatMoney(ledger.expenses)),
            ),
            DetailField(
              label: 'Margin',
              child: _Amount(text: formatMoney(ledger.margin), strong: true),
            ),
            for (final c in ledger.expenseByCategory)
              DetailField(
                label:
                    '${c.category.label} · ${c.count} '
                    '${c.count == 1 ? 'entry' : 'entries'}',
                child: _Amount(text: formatMoney(c.amount)),
              ),
          ],
        ),
      ),
    );
  }
}

/// The period's entries, newest first, voided ones marked.
class VehicleEntriesCard extends StatelessWidget {
  const VehicleEntriesCard({
    required this.ledger,
    required this.projectNames,
    required this.onOpenProject,
    this.onRetryProjectNames,
    this.onOpenAttachment,
    this.onCorrect,
    this.onVoid,
    super.key,
  });

  final AsyncValue<VehicleLedger> ledger;
  final AsyncValue<Map<String, String>> projectNames;
  final VoidCallback? onRetryProjectNames;
  final ValueChanged<String> onOpenProject;
  final ValueChanged<String>? onOpenAttachment;
  final ValueChanged<VehicleTransaction>? onCorrect;
  final ValueChanged<VehicleTransaction>? onVoid;

  @override
  Widget build(BuildContext context) {
    final count = ledger.value?.transactions.length;
    final names = projectNames.value ?? const <String, String>{};
    final namesFailed = projectNames.hasError;
    return SurfaceCard(
      title: 'Entries',
      subtitle: count == null
          ? null
          : '$count ${count == 1 ? 'entry' : 'entries'} in this period',
      child: _LedgerState(
        ledger: ledger,
        onRetry: null,
        builder: (ledger) => ledger.transactions.isEmpty
            ? const Padding(
                padding: EdgeInsets.all(16),
                child: Text('No entries in this period.'),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (namesFailed &&
                      ledger.transactions.any((t) => t.projectId != null))
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
                      child: LoadNotice(
                        subject: 'Project names',
                        error: projectNames.error,
                        retryLabel: 'Reload project names',
                        onRetry: onRetryProjectNames,
                      ),
                    ),
                  for (final t in ledger.transactions)
                    _EntryTile(
                      key: ValueKey(t.id),
                      entry: t,
                      projectName: t.projectId == null
                          ? null
                          : names[t.projectId] ?? 'Linked project',
                      onOpenProject: onOpenProject,
                      onOpenAttachment: onOpenAttachment,
                      onCorrect: t.isVoided ? null : onCorrect,
                      onVoid: t.isVoided ? null : onVoid,
                    ),
                ],
              ),
      ),
    );
  }
}

class _LedgerState extends StatelessWidget {
  const _LedgerState({
    required this.ledger,
    required this.onRetry,
    required this.builder,
  });

  final AsyncValue<VehicleLedger> ledger;
  final VoidCallback? onRetry;
  final Widget Function(VehicleLedger ledger) builder;

  @override
  Widget build(BuildContext context) {
    final data = ledger.value;
    // Checked before the data: after a mutation the refetch can fail while
    // the earlier figures are still cached, and they must not look current.
    if (data != null && ledger.hasError) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: LoadNotice(
              subject: 'The latest figures',
              error: ledger.error,
              retryLabel: 'Reload period',
              onRetry: onRetry,
            ),
          ),
          builder(data),
        ],
      );
    }
    if (data != null) return builder(data);
    if (ledger.hasError) {
      final retry = onRetry;
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            Text(asyncErrorMessage(ledger.error)),
            if (retry != null)
              OutlinedButton(onPressed: retry, child: const Text('Try again')),
          ],
        ),
      );
    }
    return const Padding(
      padding: EdgeInsets.all(16),
      child: LinearProgressIndicator(semanticsLabel: 'Loading entries'),
    );
  }
}

class _Amount extends StatelessWidget {
  const _Amount({required this.text, this.strong = false});

  final String text;
  final bool strong;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: AppTypography.amount.copyWith(
      fontWeight: strong ? FontWeight.w700 : null,
    ),
  );
}

enum _EntryAction { correct, voidEntry }

class _EntryTile extends StatelessWidget {
  const _EntryTile({
    required this.entry,
    required this.projectName,
    required this.onOpenProject,
    required this.onOpenAttachment,
    required this.onCorrect,
    required this.onVoid,
    super.key,
  });

  final VehicleTransaction entry;
  final String? projectName;
  final ValueChanged<String> onOpenProject;
  final ValueChanged<String>? onOpenAttachment;
  final ValueChanged<VehicleTransaction>? onCorrect;
  final ValueChanged<VehicleTransaction>? onVoid;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final income = entry.direction == VehicleTransactionDirection.income;
    final correct = onCorrect;
    final voidEntry = onVoid;
    final projectId = entry.projectId;
    final projectName = this.projectName;
    final description = entry.description;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: scheme.outlineVariant)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      '${entry.category.label} · '
                      '${formatDate(entry.transactionDate)}',
                      style: context.textTheme.titleSmall,
                    ),
                    if (entry.isVoided)
                      StatusBadge(
                        label: entry.status.label,
                        tone: entry.status.tone,
                      ),
                  ],
                ),
                Text(
                  '${income ? 'Income' : 'Cost'} · ${entry.mode.label}'
                  '${description == null ? '' : ' · $description'}',
                  style: context.textTheme.bodySmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if ((projectId != null && projectName != null) ||
                    (entry.attachmentId != null && onOpenAttachment != null))
                  Wrap(
                    spacing: 4,
                    children: [
                      if (projectId != null && projectName != null)
                        TextButton.icon(
                          onPressed: () => onOpenProject(projectId),
                          icon: const Icon(LucideIcons.externalLink, size: 14),
                          label: Text(projectName),
                        ),
                      if (entry.attachmentId case final attachmentId?
                          when onOpenAttachment != null)
                        TextButton.icon(
                          onPressed: () => onOpenAttachment!(attachmentId),
                          icon: const Icon(LucideIcons.paperclip, size: 14),
                          label: const Text('Open attachment'),
                        ),
                    ],
                  ),
              ],
            ),
          ),
          Text(
            '${income ? '+' : '−'}${formatMoney(entry.amount)}',
            style: AppTypography.amount.copyWith(
              decoration: entry.isVoided ? TextDecoration.lineThrough : null,
            ),
          ),
          if (correct != null || voidEntry != null)
            PopupMenuButton<_EntryAction>(
              tooltip: 'Entry actions',
              icon: const Icon(LucideIcons.ellipsisVertical, size: 18),
              onSelected: (action) {
                switch (action) {
                  case _EntryAction.correct:
                    correct?.call(entry);
                  case _EntryAction.voidEntry:
                    voidEntry?.call(entry);
                }
              },
              itemBuilder: (context) => [
                if (correct != null)
                  const PopupMenuItem(
                    value: _EntryAction.correct,
                    child: Text('Correct entry'),
                  ),
                if (voidEntry != null)
                  const PopupMenuItem(
                    value: _EntryAction.voidEntry,
                    child: Text('Void entry'),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
