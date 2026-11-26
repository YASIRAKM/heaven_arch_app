import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_ledger.dart';
import 'package:heavens_architecture/features/projects/presentation/widgets/inline_async.dart';
import 'package:heavens_architecture/features/projects/presentation/widgets/ledger_entry_tile.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/projects/project_labels.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/module_page_frame.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The workspace Overview: server balance metrics, project details, recent
/// ledger activity and who has access.
class OverviewTabView extends StatelessWidget {
  const OverviewTabView({
    required this.detail,
    required this.ledger,
    required this.assignments,
    required this.onViewLedger,
    required this.onRetryLedger,
    required this.onRetryAssignments,
    this.onAssign,
    this.onUnassign,
    this.closedNotice,
    super.key,
  });

  /// How many recent entries the overview shows.
  static const recentCount = 5;

  final ProjectDetail detail;
  final AsyncValue<ProjectLedger> ledger;
  final AsyncValue<List<ProjectAssignment>> assignments;
  final VoidCallback onViewLedger;
  final VoidCallback onRetryLedger;
  final VoidCallback onRetryAssignments;

  /// Null when the role cannot manage access.
  final VoidCallback? onAssign;
  final ValueChanged<ProjectAssignment>? onUnassign;
  final String? closedNotice;

  @override
  Widget build(BuildContext context) {
    final b = detail.balance;
    final p = detail.project;
    final closedNotice = this.closedNotice;
    return ModuleSectionList(
      children: [
        MetricGrid(
          metrics: [
            MetricData(
              label: 'Approved contract value',
              value: formatMoneyCompact(b.approvedContractValue),
              note: 'Approved quotations and variations',
              icon: LucideIcons.fileText,
            ),
            MetricData(
              label: 'Client advances',
              value: formatMoneyCompact(b.advancesReceived),
              note: 'Received against this project',
              icon: LucideIcons.banknote,
            ),
            MetricData(
              label: 'Project debits',
              value: formatMoneyCompact(b.debits),
              note: 'Bills, labour, site and vehicle costs',
              icon: LucideIcons.receipt,
            ),
            MetricData(
              label: 'Remaining project credit',
              value: formatMoneyCompact(b.balance),
              note: 'Not cash or vendor payable',
              icon: LucideIcons.walletCards,
              tone: MetricTone.positive,
            ),
          ],
        ),
        if (closedNotice != null)
          Callout(message: closedNotice, tone: CalloutTone.warning),
        SurfaceCard(
          title: 'Project details',
          child: DetailFieldList(
            layout: DetailFieldLayout.grid,
            fields: [
              DetailField(label: 'Client owner', value: p.clientName),
              DetailField(label: 'Category', value: p.category.label),
              DetailField(label: 'Site address', value: p.siteAddress),
              DetailField(label: 'Place', value: p.place),
              DetailField(
                label: 'Ground floor',
                value: formatArea(p.groundFloorSqft),
              ),
              DetailField(
                label: 'First floor',
                value: formatArea(p.firstFloorSqft),
              ),
              DetailField(
                label: 'Total area',
                value:
                    '${formatArea(p.totalSqft)}'
                    '${p.totalSqftOverridden ? ' (override)' : ''}',
              ),
              DetailField(label: 'Designer', value: p.designerName),
              DetailField(label: 'Contractor', value: p.contractorName),
              DetailField(
                label: 'Start date',
                value: p.startDate == null ? null : formatDate(p.startDate!),
              ),
              DetailField(
                label: 'Target date',
                value: p.endDate == null ? null : formatDate(p.endDate!),
              ),
              DetailField(label: 'Notes', value: p.notes),
            ],
          ),
        ),
        SurfaceCard(
          title: 'Recent project activity',
          subtitle: 'Linked sources from the project ledger',
          trailing: TextButton.icon(
            onPressed: onViewLedger,
            icon: const Icon(LucideIcons.arrowRight, size: 14),
            label: const Text('View project ledger'),
          ),
          footnote:
              'Ledger totals reflect approved and posted sources; drafts do '
              'not change the balance.',
          child: _RecentActivity(ledger: ledger, onRetry: onRetryLedger),
        ),
        SurfaceCard(
          title: 'Project access',
          subtitle: 'Site supervisors and viewers assigned to this project',
          trailing: onAssign == null
              ? null
              : TextButton.icon(
                  onPressed: onAssign,
                  icon: const Icon(LucideIcons.userPlus, size: 14),
                  label: const Text('Assign member'),
                ),
          child: _Assignments(
            assignments: assignments,
            onRetry: onRetryAssignments,
            onUnassign: onUnassign,
          ),
        ),
      ],
    );
  }
}

class _RecentActivity extends StatelessWidget {
  const _RecentActivity({required this.ledger, required this.onRetry});

  final AsyncValue<ProjectLedger> ledger;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return InlineAsync<ProjectLedger>(
      value: ledger,
      onRetry: onRetry,
      loadingMessage: 'Loading activity',
      data: (context, ledger) {
        if (ledger.entries.isEmpty) {
          return const InlineMessage(
            title: 'No ledger activity yet',
            message:
                'Approved quotations, advances and posted costs appear here.',
          );
        }
        final recent = ledger.entries.reversed
            .take(OverviewTabView.recentCount)
            .toList();
        return Column(
          children: [
            for (final entry in recent)
              LedgerEntryTile(key: ValueKey(entry.id), entry: entry),
          ],
        );
      },
    );
  }
}

class _Assignments extends StatelessWidget {
  const _Assignments({
    required this.assignments,
    required this.onRetry,
    required this.onUnassign,
  });

  final AsyncValue<List<ProjectAssignment>> assignments;
  final VoidCallback onRetry;
  final ValueChanged<ProjectAssignment>? onUnassign;

  @override
  Widget build(BuildContext context) {
    final onUnassign = this.onUnassign;
    return InlineAsync<List<ProjectAssignment>>(
      value: assignments,
      onRetry: onRetry,
      loadingMessage: 'Loading access',
      data: (context, list) {
        if (list.isEmpty) {
          return const InlineMessage(
            title: 'No assigned members',
            message:
                'Owners and administrators see every project. Assign site '
                'supervisors or viewers to give them access.',
          );
        }
        return Column(
          children: [
            for (final a in list)
              ListTile(
                key: ValueKey(a.userId),
                contentPadding: EdgeInsets.zero,
                title: Text(a.fullName),
                subtitle: Text('${a.role.label} · ${a.email}'),
                trailing: onUnassign == null
                    ? null
                    : IconButton(
                        tooltip: 'Remove ${a.fullName}',
                        icon: const Icon(LucideIcons.userMinus),
                        onPressed: () => onUnassign(a),
                      ),
              ),
          ],
        );
      },
    );
  }
}
