import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_deduction.dart';
import 'package:heavens_architecture/features/payroll/presentation/widgets/payroll_amount_text.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/module_dialog_frame.dart';

/// One deduction, with edit and delete while it is not yet applied.
class PayrollDeductionDetailView extends StatelessWidget {
  const PayrollDeductionDetailView({
    required this.deduction,
    required this.onClose,
    this.onEdit,
    this.onDelete,
    super.key,
  });

  final PayrollDeduction deduction;
  final VoidCallback onClose;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final d = deduction;
    final edit = onEdit;
    final delete = onDelete;
    return ModuleDialogFrame(
      title: d.employeeName,
      subtitle: 'Deduction · ${formatDate(d.deductionDate)}',
      maxWidth: 540,
      onClose: onClose,
      actions: [
        if (delete != null)
          OutlinedButton(onPressed: delete, child: const Text('Delete')),
        if (edit != null)
          FilledButton(onPressed: edit, child: const Text('Edit deduction')),
        if (edit == null && delete == null)
          OutlinedButton(onPressed: onClose, child: const Text('Close')),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          if (d.isApplied)
            const Callout(
              message:
                  'Applied to a payroll payment. It can no longer be changed; '
                  'record a correcting deduction in a later week.',
            ),
          DetailFieldList(
            fields: [
              DetailField(label: 'Employee', value: d.employeeName),
              DetailField(label: 'Date', value: formatDate(d.deductionDate)),
              DetailField(
                label: 'Amount',
                child: PayrollAmountText(d.amount),
              ),
              DetailField(label: 'Reason', value: d.reason),
              DetailField(
                label: 'Approval',
                value: d.isApproved ? 'Approved' : 'Not approved yet',
              ),
              DetailField(
                label: 'Recorded',
                value: formatDateTime(d.createdAtUtc),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
