import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/labor_allocation.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_payment.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_labels.dart';
import 'package:heavens_architecture/features/payroll/presentation/widgets/payroll_amount_text.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/module_dialog_frame.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

/// One employee line of a run: wage snapshot, calculation, project labour
/// allocations and payment or cancellation details. Opened from "Review
/// line" (React `rowAction`).
class PayrollPaymentLineView extends StatelessWidget {
  const PayrollPaymentLineView({
    required this.payment,
    required this.weekLabel,
    required this.onClose,
    this.onMarkPaid,
    this.onCancelPayment,
    this.onOpenProject,
    this.onOpenCashbook,
    super.key,
  });

  final PayrollPayment payment;
  final String weekLabel;
  final VoidCallback onClose;
  final VoidCallback? onMarkPaid;
  final VoidCallback? onCancelPayment;

  /// Opens the project workspace a labour allocation is debited to.
  final ValueChanged<String>? onOpenProject;

  /// Opens the cashbook, where a paid line's outflow is recorded.
  final VoidCallback? onOpenCashbook;

  @override
  Widget build(BuildContext context) {
    final p = payment;
    final markPaid = onMarkPaid;
    final cancel = onCancelPayment;
    final cashbook = onOpenCashbook;
    return ModuleDialogFrame(
      title: p.employeeName,
      subtitle: '$weekLabel · ${p.status.label}',
      onClose: onClose,
      actions: [
        if (cashbook != null)
          TextButton(onPressed: cashbook, child: const Text('View cashbook')),
        if (cancel != null)
          OutlinedButton(
            onPressed: cancel,
            child: const Text('Cancel payment'),
          ),
        if (markPaid != null)
          FilledButton(
            onPressed: markPaid,
            child: Text('Mark paid ${formatMoney(p.netPay)}'),
          ),
        if (markPaid == null && cancel == null)
          OutlinedButton(onPressed: onClose, child: const Text('Close')),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: StatusBadge(label: p.status.label, tone: p.status.tone),
          ),
          _Section(
            title: 'Wage snapshot',
            fields: [
              DetailField(label: 'Wage basis', value: p.wageType.label),
              DetailField(
                label: 'Daily rate',
                child: PayrollAmountText(p.dailyRate),
              ),
              DetailField(
                label: 'Overtime per hour',
                child: PayrollAmountText(p.hourlyOtRate),
              ),
              DetailField(
                label: 'Overtime per shift',
                child: PayrollAmountText(p.shiftOtRate),
              ),
              DetailField(label: 'Payee', value: p.payee),
            ],
          ),
          _Section(
            title: 'Calculation',
            fields: [
              DetailField(
                label: 'Attendance units',
                value: PayrollFormat.units(p.payableUnits),
              ),
              DetailField(
                label: 'Regular pay',
                child: PayrollAmountText(p.regularPay),
              ),
              DetailField(
                label: 'Overtime',
                value: PayrollFormat.overtime(
                  p.overtimeHours,
                  p.overtimeShifts,
                ),
              ),
              DetailField(
                label: 'Overtime pay',
                child: PayrollAmountText(p.otPay),
              ),
              DetailField(
                label: 'Gross pay',
                child: PayrollAmountText(p.grossPay),
              ),
              DetailField(
                label: 'Advances recovered',
                child: PayrollAmountText(p.advances, negate: true),
              ),
              DetailField(
                label: 'Deductions',
                child: PayrollAmountText(p.deductions, negate: true),
              ),
              DetailField(
                label: 'Net pay',
                child: PayrollAmountText(p.netPay, emphasize: true),
              ),
              DetailField(label: 'Basis', value: p.calculationNotes),
            ],
          ),
          _Allocations(
            allocations: p.allocations,
            onOpenProject: onOpenProject,
          ),
          if (p.status == PayrollPaymentStatus.paid)
            _Section(
              title: 'Payment',
              fields: [
                DetailField(
                  label: 'Paid on',
                  value: p.paidDate == null ? null : formatDate(p.paidDate!),
                ),
                DetailField(label: 'Method', value: p.paymentMode?.label),
                DetailField(label: 'Reference', value: p.paymentReference),
                DetailField(
                  label: 'Recorded',
                  value: p.paidAtUtc == null
                      ? null
                      : formatDateTime(p.paidAtUtc!),
                ),
              ],
            ),
          if (p.status == PayrollPaymentStatus.cancelled)
            _Section(
              title: 'Cancellation',
              fields: [
                DetailField(label: 'Reason', value: p.cancelReason),
                DetailField(
                  label: 'Cancelled',
                  value: p.cancelledAtUtc == null
                      ? null
                      : formatDateTime(p.cancelledAtUtc!),
                ),
              ],
            ),
          if (p.status == PayrollPaymentStatus.pending && markPaid == null)
            const Callout(
              message:
                  'This line can be paid once the run is approved. Approval '
                  'is not a payment.',
            ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.fields});

  final String title;
  final List<DetailField> fields;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        Semantics(
          header: true,
          child: Text(title, style: context.textTheme.titleSmall),
        ),
        DetailFieldList(fields: fields),
      ],
    );
  }
}

class _Allocations extends StatelessWidget {
  const _Allocations({required this.allocations, required this.onOpenProject});

  final List<LaborAllocation> allocations;
  final ValueChanged<String>? onOpenProject;

  @override
  Widget build(BuildContext context) {
    final open = onOpenProject;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        Semantics(
          header: true,
          child: Text('Project labour', style: context.textTheme.titleSmall),
        ),
        Text(
          'Debited to each project when this line is paid, separately from '
          'the cash payout.',
          style: context.textTheme.bodySmall?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
        if (allocations.isEmpty) const Text('No labour allocation.'),
        for (final (index, a) in allocations.indexed)
          DetailFieldList(
            fields: [
              DetailField(
                label: a.projectId == null
                    ? 'Not allocated to a project'
                    : 'Project ${index + 1}',
                child: _AllocationValue(
                  allocation: a,
                  onOpen: a.projectId == null || open == null
                      ? null
                      : () => open(a.projectId!),
                ),
              ),
            ],
          ),
      ],
    );
  }
}

class _AllocationValue extends StatelessWidget {
  const _AllocationValue({required this.allocation, required this.onOpen});

  final LaborAllocation allocation;
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final a = allocation;
    final open = onOpen;
    final overtime = PayrollFormat.overtime(a.overtimeHours, a.overtimeShifts);
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          '${PayrollFormat.units(a.units)} '
          '${a.units == Decimal.one ? 'day' : 'days'}'
          '${overtime == '—' ? '' : ' · OT $overtime'}',
        ),
        PayrollAmountText(a.amount),
        if (open != null)
          TextButton(onPressed: open, child: const Text('Open project')),
      ],
    );
  }
}
