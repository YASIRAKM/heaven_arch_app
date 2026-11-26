import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/bills/presentation/providers/bill_actions_controller.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';

/// `VoidMaterialBillRequestValidator`: reason required, at most 500.
const billVoidReason = TextAreaFieldSpec(
  key: 'reason',
  label: 'Reason',
  required: true,
  maxLength: 500,
);

/// Voids a bill. An unposted bill changes no ledger; a posted bill gets
/// audited reversal entries for the bill and every return
/// (`MaterialBillService.VoidAsync`). Pops with `true` once the server
/// confirms.
class BillVoidHost extends ConsumerWidget {
  const BillVoidHost({
    required this.billId,
    required this.summary,
    this.isPosted = false,
    super.key,
  });

  final String billId;
  final String summary;

  /// The bill is posted, so voiding reverses ledger entries.
  final bool isPosted;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = billActionsControllerProvider(billId);
    ref.listen(provider, (previous, next) {
      final isVoid = ref.read(provider.notifier).action == BillAction.voidBill;
      if (isVoid && next.result != null && previous?.result == null) {
        Navigator.of(context).pop(true);
      }
    });
    final state = ref.watch(provider);
    final isVoid = ref.read(provider.notifier).action == BillAction.voidBill;
    return RecordFormDialog(
      title: 'Void bill',
      subtitle: summary,
      note: isPosted
          ? 'This bill is posted. Voiding adds audited reversal entries, '
                "dated today's business date, that take the bill and every "
                'recorded return back out of the vendor and project ledgers. '
                'It stays in history as Voided and cannot be undone.'
          : 'This bill was never posted, so voiding it changes no ledger. It '
                'stays in history as Voided and cannot be edited again.',
      fields: const [billVoidReason],
      submitLabel: 'Void bill',
      keyGenerator: ref.read(idempotencyKeyGeneratorProvider),
      isSubmitting: isVoid && state.isRunning,
      failure: isVoid ? state.failure : null,
      onCancel: () => Navigator.of(context).pop(),
      onSubmit: (submission) => unawaited(
        ref
            .read(provider.notifier)
            .voidBill(submission.values.get(billVoidReason)!.trim()),
      ),
    );
  }
}
