import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_records.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/projects/project_labels.dart';
import 'package:heavens_architecture/shared/widgets/module/module_records_card.dart';
import 'package:heavens_architecture/shared/widgets/records_table.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// One page holding a whole unpaged list, so it fits the records card.
Paged<T> singlePage<T>(List<T> items) => Paged<T>(
  items: items,
  page: 1,
  pageSize: items.length,
  totalCount: items.length,
  totalPages: 1,
);

/// The workspace Quotations tab: the project's quotation and variation
/// versions (read-only here; the Quotations module owns editing and
/// approval).
class QuotationsTabView extends StatelessWidget {
  const QuotationsTabView({
    required this.quotations,
    required this.onOpen,
    required this.onRetry,
    required this.onOpenInQuotations,
    this.onAdd,
    this.addDisabledReason,
    super.key,
  });

  final AsyncValue<List<ProjectQuotation>> quotations;
  final ValueChanged<ProjectQuotation> onOpen;
  final VoidCallback onRetry;

  /// Opens the Quotations module filtered to this project.
  final VoidCallback onOpenInQuotations;
  final VoidCallback? onAdd;
  final String? addDisabledReason;

  @override
  Widget build(BuildContext context) {
    return ModuleRecordsCard<ProjectQuotation>(
      title: 'Project quotations',
      records: quotations.whenData(singlePage),
      onRetry: onRetry,
      rowKey: (q) => q.id,
      rowActionLabel: 'Open quotation',
      onRowAction: onOpen,
      toolbarTrailing: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          OutlinedButton.icon(
            onPressed: onOpenInQuotations,
            icon: const Icon(LucideIcons.externalLink, size: 15),
            label: const Text('Open in Quotations'),
          ),
          _AddButton(
            label: 'Add quotation',
            onPressed: onAdd,
            disabledReason: addDisabledReason,
          ),
        ],
      ),
      emptyCopy: const ModuleEmptyCopy(
        emptyTitle: 'No quotations yet',
        emptyMessage:
            'Approved quotations and variations add project credit. Drafts '
            'and submitted versions do not.',
      ),
      columns: [
        RecordColumn(
          label: 'Quotation',
          width: 220,
          cell: (_, q) => Text('${q.quotationNumber} · ${q.title}'),
        ),
        RecordColumn(
          label: 'Kind',
          width: 110,
          cell: (_, q) => Text(q.kind.label),
        ),
        RecordColumn(
          label: 'Version',
          width: 90,
          cell: (_, q) => Text('v${q.version}'),
        ),
        RecordColumn(
          label: 'Date',
          width: 130,
          cell: (_, q) => Text(formatDate(q.quotationDate)),
        ),
        RecordColumn(
          label: 'Grand total',
          width: 150,
          numeric: true,
          cell: (_, q) => Text(formatMoney(q.grandTotal)),
        ),
        RecordColumn(
          label: 'Status',
          width: 130,
          cell: (_, q) =>
              StatusBadge(label: q.status.label, tone: q.status.tone),
        ),
      ],
    );
  }
}

/// The workspace Bills tab: material bills for this project, paged (the
/// Bills module owns review and posting).
class BillsTabView extends StatelessWidget {
  const BillsTabView({
    required this.bills,
    required this.onOpen,
    required this.onRetry,
    required this.onPageChanged,
    this.onAdd,
    this.addDisabledReason,
    super.key,
  });

  final AsyncValue<Paged<ProjectBill>> bills;
  final ValueChanged<ProjectBill> onOpen;
  final VoidCallback onRetry;
  final ValueChanged<int> onPageChanged;
  final VoidCallback? onAdd;
  final String? addDisabledReason;

  @override
  Widget build(BuildContext context) {
    return ModuleRecordsCard<ProjectBill>(
      title: 'Material bills',
      records: bills,
      onRetry: onRetry,
      rowKey: (b) => b.id,
      rowActionLabel: 'Open bill',
      onRowAction: onOpen,
      query: ModuleRecordsQuery(onPageChanged: onPageChanged),
      toolbarTrailing: _AddButton(
        label: 'Add bill',
        onPressed: onAdd,
        disabledReason: addDisabledReason,
      ),
      emptyCopy: const ModuleEmptyCopy(
        emptyTitle: 'No material bills yet',
        emptyMessage:
            'A posted bill, net of returns, debits project credit and '
            'increases vendor payable. Payment is a separate cashbook event.',
      ),
      columns: [
        RecordColumn(
          label: 'Bill',
          width: 200,
          cell: (_, b) => Text('${b.billNumber} · ${b.vendorName}'),
        ),
        RecordColumn(
          label: 'Date',
          width: 130,
          cell: (_, b) => Text(formatDate(b.billDate)),
        ),
        RecordColumn(
          label: 'Net amount',
          width: 150,
          numeric: true,
          cell: (_, b) => Text(formatMoney(b.netAmount)),
        ),
        RecordColumn(
          label: 'Net after returns',
          width: 160,
          numeric: true,
          cell: (_, b) => Text(formatMoney(b.netAfterReturns)),
        ),
        RecordColumn(
          label: 'Status',
          width: 120,
          cell: (_, b) =>
              StatusBadge(label: b.status.label, tone: b.status.tone),
        ),
      ],
    );
  }
}

class _AddButton extends StatelessWidget {
  const _AddButton({
    required this.label,
    required this.onPressed,
    required this.disabledReason,
  });

  final String label;
  final VoidCallback? onPressed;
  final String? disabledReason;

  @override
  Widget build(BuildContext context) {
    final button = FilledButton.icon(
      onPressed: onPressed,
      icon: const Icon(LucideIcons.plus, size: 15),
      label: Text(label),
    );
    final reason = disabledReason;
    if (onPressed != null || reason == null) return button;
    return Tooltip(message: reason, child: button);
  }
}
