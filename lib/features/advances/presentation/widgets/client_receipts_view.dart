import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_enums.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/domain/entities/client_advance.dart';
import 'package:heavens_architecture/features/advances/presentation/widgets/advance_labels.dart';
import 'package:heavens_architecture/features/advances/presentation/widgets/advance_view_parts.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_list_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';
import 'package:heavens_architecture/shared/widgets/module/module_records_card.dart';
import 'package:heavens_architecture/shared/widgets/records_table.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Callbacks of the client receipts flow. A null optional callback disables
/// its action.
@immutable
final class ClientReceiptsActions {
  const ClientReceiptsActions({
    required this.onFlowChanged,
    required this.onStatusChanged,
    required this.onChooseProject,
    required this.onOpen,
    required this.onRetry,
    this.onRecord,
    this.recordDisabledReason,
    this.onOpenProjectLedger,
    this.onReturn,
    this.returnLabel,
  });

  final ValueChanged<AdvanceFlow> onFlowChanged;

  /// Null shows every status.
  final ValueChanged<RecordStatus?> onStatusChanged;
  final VoidCallback onChooseProject;
  final ValueChanged<ClientAdvance> onOpen;
  final VoidCallback onRetry;
  final VoidCallback? onRecord;
  final String? recordDisabledReason;

  /// Source link to the project workspace ledger.
  final VoidCallback? onOpenProjectLedger;
  final VoidCallback? onReturn;
  final String? returnLabel;
}

/// Advances, "Client receipts" view (React `modules.advances.views['Client
/// receipts']`): client cash received against one project. Each receipt is
/// a cashbook inflow and project credit; never netted with employee
/// advances (UX §4.10).
class ClientReceiptsView extends StatelessWidget {
  const ClientReceiptsView({
    required this.actions,
    this.project,
    this.receipts,
    this.status,
    super.key,
  });

  /// Null until a project is chosen.
  final AsyncValue<AdvanceProjectSummary>? project;

  /// Null until a project is chosen.
  final AsyncValue<List<ClientAdvance>>? receipts;
  final RecordStatus? status;
  final ClientReceiptsActions actions;

  static const _filters = <ModuleOption<RecordStatus?>>[
    ModuleOption(value: null, label: 'All records'),
    ModuleOption(value: RecordStatus.active, label: 'Posted'),
    ModuleOption(value: RecordStatus.voided, label: 'Voided'),
  ];

  @override
  Widget build(BuildContext context) {
    final a = actions;
    final summary = project?.value;
    final status = this.status;
    final record = ModuleAction(
      label: 'Record client receipt',
      icon: LucideIcons.plus,
      emphasis: ModuleActionEmphasis.primary,
      onPressed: a.onRecord,
      disabledReason: a.onRecord == null ? a.recordDisabledReason : null,
    );
    return ModuleListScaffold<ClientAdvance>(
      eyebrow: 'Money',
      title: 'Advances',
      subtitle:
          'Client cash received and employee salary advances stay in separate '
          'flows.',
      primaryAction: record,
      secondaryActions: [
        if (a.onReturn case final onReturn?)
          ModuleAction(
            label: 'Back to ${a.returnLabel ?? 'previous view'}',
            icon: LucideIcons.arrowLeft,
            emphasis: ModuleActionEmphasis.quiet,
            onPressed: onReturn,
          ),
      ],
      views: advanceFlowOptions(
        selected: AdvanceFlow.client,
        onChanged: a.onFlowChanged,
      ),
      metrics: _metrics(summary),
      notices: [
        const Callout(
          message:
              'Client cash received: a cashbook inflow and project credit. '
              'Client receipts and employee salary advances have opposite '
              'cash directions and separate balances.',
        ),
        const Callout(
          message: 'Do not use a quotation link as proof of an actual receipt.',
        ),
        if (summary != null && summary.project.isClosed)
          const Callout(
            tone: CalloutTone.warning,
            message:
                'This project is closed by a finalized settlement. Receipts '
                'cannot be recorded until an owner reopens it.',
          ),
      ],
      extras: _ProjectPanel(
        project: project,
        onChoose: a.onChooseProject,
        onOpenLedger: a.onOpenProjectLedger,
      ),
      recordsTitle: 'Client cash received',
      records: singlePage(
        receipts,
        (r) => status == null || r.status == status,
      ),
      onRetry: a.onRetry,
      columns: _columns,
      rowKey: (r) => r.id,
      rowActionLabel: 'View receipt',
      onRowAction: a.onOpen,
      query: ModuleRecordsQuery(
        filters: ModuleOptionSet<RecordStatus?>(
          options: _filters,
          selected: status,
          onChanged: a.onStatusChanged,
        ),
        isFiltered: status != null,
        onClearFilters: () => a.onStatusChanged(null),
      ),
      emptyCopy: ModuleEmptyCopy(
        emptyTitle: project == null
            ? 'Choose a project'
            : 'No client receipts yet',
        emptyMessage: project == null
            ? 'Client receipts are recorded against one project. Choose a '
                  'project to see and record them.'
            : 'Receipts recorded for this project appear here.',
        emptyAction: project == null
            ? ModuleAction(
                label: 'Choose project',
                icon: LucideIcons.folderSearch,
                onPressed: a.onChooseProject,
              )
            : (a.onRecord == null ? null : record),
        noMatchTitle: 'No matching receipts',
        noMatchMessage: 'No receipts have this status.',
      ),
    );
  }

  static List<MetricData> _metrics(AdvanceProjectSummary? summary) => [
    MetricData(
      label: 'Client receipts',
      value: summary == null
          ? '—'
          : formatMoneyCompact(summary.advancesReceived),
      note: 'Cash inflow + project credit',
      icon: LucideIcons.banknote,
    ),
    MetricData(
      label: 'Remaining project credit',
      value: summary == null ? '—' : formatMoneyCompact(summary.balance),
      note: 'Not cash on hand',
      icon: LucideIcons.walletCards,
      tone: MetricTone.positive,
    ),
    const MetricData(
      label: 'Distinct ledgers',
      value: '2',
      note: 'Never cross-net balances',
      icon: LucideIcons.split,
    ),
  ];

  static final _columns = <RecordColumn<ClientAdvance>>[
    RecordColumn(
      label: 'Date',
      width: 130,
      cell: (_, r) => Text(formatDate(r.receivedDate)),
    ),
    RecordColumn(
      label: 'Method',
      width: 140,
      cell: (_, r) => Text(r.mode.label),
    ),
    RecordColumn(
      label: 'Reference',
      width: 200,
      cell: (_, r) => Text(
        r.reference ?? '—',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    ),
    RecordColumn(
      label: 'Amount',
      width: 150,
      numeric: true,
      cell: (_, r) => Text(formatMoney(r.amount)),
    ),
    RecordColumn(
      label: 'Status',
      width: 120,
      cell: (_, r) => StatusBadge(label: r.status.label, tone: r.status.tone),
    ),
  ];
}

class _ProjectPanel extends StatelessWidget {
  const _ProjectPanel({
    required this.project,
    required this.onChoose,
    required this.onOpenLedger,
  });

  final AsyncValue<AdvanceProjectSummary>? project;
  final VoidCallback onChoose;
  final VoidCallback? onOpenLedger;

  @override
  Widget build(BuildContext context) {
    final summary = project?.value;
    final failed = project != null && summary == null && project!.hasError;
    return AdvancePartyPanel(
      title: 'Project',
      name: summary?.project.name,
      details: [
        if (summary != null) ...[
          'Client: ${summary.project.clientName}',
          'Status: ${summary.project.status.label}',
        ],
      ],
      emptyMessage: failed
          ? 'This project could not be loaded. It may not exist or you may '
                'not have access.'
          : (project == null ? 'No project chosen.' : 'Loading project…'),
      chooseAction: ModuleAction(
        label: summary == null ? 'Choose project' : 'Change project',
        icon: LucideIcons.folderSearch,
        onPressed: onChoose,
      ),
      links: [
        if (summary != null && onOpenLedger != null)
          ModuleAction(
            label: 'Open project ledger',
            icon: LucideIcons.bookOpen,
            emphasis: ModuleActionEmphasis.quiet,
            onPressed: onOpenLedger,
          ),
      ],
    );
  }
}
