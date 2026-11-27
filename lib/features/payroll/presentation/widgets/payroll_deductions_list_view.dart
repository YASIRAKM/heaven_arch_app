import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_deduction.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_list_query.dart';
import 'package:heavens_architecture/features/payroll/presentation/widgets/payroll_amount_text.dart';
import 'package:heavens_architecture/features/payroll/presentation/widgets/payroll_runs_list_view.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:heavens_architecture/shared/widgets/module/module_list_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/module_records_card.dart';
import 'package:heavens_architecture/shared/widgets/records_table.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Reasoned payroll deductions (UX §4.12 "reasoned deductions").
class PayrollDeductionsListView extends StatelessWidget {
  const PayrollDeductionsListView({
    required this.deductions,
    required this.onViewChanged,
    required this.onPageChanged,
    required this.onOpenDeduction,
    required this.onRetry,
    this.onAdd,
    this.addDisabledReason,
    this.returnContext,
    this.onReturn,
    super.key,
  });

  final AsyncValue<Paged<PayrollDeduction>> deductions;
  final ValueChanged<PayrollListView> onViewChanged;
  final ValueChanged<int> onPageChanged;
  final ValueChanged<PayrollDeduction> onOpenDeduction;
  final VoidCallback onRetry;
  final VoidCallback? onAdd;
  final String? addDisabledReason;
  final ReturnContext? returnContext;
  final VoidCallback? onReturn;

  @override
  Widget build(BuildContext context) {
    final add = ModuleAction(
      label: 'Add deduction',
      icon: LucideIcons.plus,
      emphasis: ModuleActionEmphasis.primary,
      onPressed: onAdd,
      disabledReason: addDisabledReason,
    );
    return ModuleListScaffold<PayrollDeduction>(
      eyebrow: PayrollListCopy.eyebrow,
      title: PayrollListCopy.title,
      subtitle: PayrollListCopy.subtitle,
      primaryAction: add,
      views: PayrollListCopy.views(
        selected: PayrollListView.deductions,
        onChanged: onViewChanged,
      ),
      notices: [
        if (returnContext case final back?)
          if (onReturn case final returnTap?)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: ReturnLink(returnContext: back, onPressed: returnTap),
            ),
        const Callout(
          message:
              'Approved deductions dated inside a week are applied when that '
              'week is generated. Once applied, a deduction can no longer be '
              'changed.',
        ),
      ],
      recordsTitle: 'Deductions',
      records: deductions,
      onRetry: onRetry,
      columns: _columns,
      rowKey: (d) => d.id,
      rowActionLabel: 'Open deduction',
      onRowAction: onOpenDeduction,
      mediumLayout: RecordsMediumLayout.table,
      query: ModuleRecordsQuery(onPageChanged: onPageChanged),
      emptyCopy: ModuleEmptyCopy(
        emptyTitle: 'No deductions yet',
        emptyMessage: 'Record a reasoned deduction for an employee.',
        emptyAction: add,
      ),
    );
  }

  static final _columns = <RecordColumn<PayrollDeduction>>[
    RecordColumn(
      label: 'Employee',
      width: 200,
      cell: (_, d) => Text(d.employeeName),
    ),
    RecordColumn(
      label: 'Date',
      width: 130,
      cell: (_, d) => Text(formatDate(d.deductionDate)),
    ),
    RecordColumn(
      label: 'Amount',
      width: 120,
      numeric: true,
      cell: (_, d) => PayrollAmountText(d.amount),
    ),
    RecordColumn(
      label: 'Reason',
      width: 220,
      cell: (_, d) =>
          Text(d.reason, maxLines: 2, overflow: TextOverflow.ellipsis),
    ),
    RecordColumn(
      label: 'Approval',
      width: 140,
      cell: (_, d) => StatusBadge(
        label: d.isApproved ? 'Approved' : 'Not approved',
        tone: d.isApproved ? StatusTone.success : StatusTone.warning,
      ),
    ),
    RecordColumn(
      label: 'Payroll',
      width: 150,
      cell: (_, d) => StatusBadge(
        label: d.isApplied ? 'Applied to a run' : 'Not applied',
        tone: d.isApplied ? StatusTone.info : StatusTone.neutral,
      ),
    ),
  ];
}
