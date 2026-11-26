import 'dart:async';

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/bills/presentation/providers/bill_actions_controller.dart';
import 'package:heavens_architecture/features/bills/presentation/providers/bills_read_providers.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:heavens_architecture/shared/widgets/module/form/confirm_action_dialog.dart';

/// "Confirm & post bill" (`POST /material-bills/{id}/post`, Draft or
/// Reviewed → Posted). The dialog names the bill, vendor, project and net
/// and sends exactly that net as `confirmedNetAmount`; the server refuses
/// it unless it equals its own net (`EnsureConfirmedTotal`). One
/// idempotency key per dialog. Pops with `true` once the server confirms.
///
/// A refused net (`fields.confirmedNetAmount`) reloads the bill, because the
/// net this dialog holds is stale; the dialog stays open and tells the user
/// to reopen it with the updated net. It never re-sends a newer net on its
/// own, so the user always confirms the amount they saw.
class BillPostHost extends ConsumerWidget {
  const BillPostHost({
    required this.billId,
    required this.summary,
    required this.netAmount,
    required this.hasProject,
    super.key,
  });

  final String billId;

  /// "Bill no. · vendor · project · net".
  final String summary;

  /// The server's net as loaded when the dialog opened.
  final Decimal netAmount;

  /// Posting debits a project only when the bill has one.
  final bool hasProject;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = billActionsControllerProvider(billId);
    ref.listen(provider, (previous, next) {
      final isPost = ref.read(provider.notifier).action == BillAction.post;
      if (!isPost) return;
      if (next.result != null && previous?.result == null) {
        Navigator.of(context).pop(true);
      } else if (next.failure case final failure?
          when previous?.failure == null && _isNetMismatch(failure)) {
        ref.invalidate(billDetailProvider(billId));
      }
    });
    final state = ref.watch(provider);
    final isPost = ref.read(provider.notifier).action == BillAction.post;
    return ConfirmActionDialog(
      title: 'Confirm & post bill',
      message: hasProject
          ? 'Posting increases the vendor payable and debits the project '
                'with this net as material cost. Posting is not a payment: '
                'no cash moves. Afterwards the bill can only be corrected by '
                'a return or by voiding it.'
          : 'Posting increases the vendor payable by this net. The bill has '
                'no project, so no project is debited. Posting is not a '
                'payment: no cash moves. Afterwards the bill can only be '
                'corrected by a return or by voiding it.',
      summary: summary,
      confirmLabel: 'Confirm & post',
      keyGenerator: ref.read(idempotencyKeyGeneratorProvider),
      isSubmitting: isPost && state.isRunning,
      failure: isPost ? _withServerReasons(state.failure) : null,
      onCancel: () => Navigator.of(context).pop(),
      onConfirm: (key) =>
          unawaited(ref.read(provider.notifier).post(netAmount, key)),
    );
  }
}

/// `EnsureConfirmedTotal` refuses with `fields.confirmedNetAmount`.
bool _isNetMismatch(Failure failure) =>
    failureFieldErrors(failure).containsKey(_netField);

const _netField = 'confirmedNetAmount';

const _reloadedHint =
    'The bill has been reloaded. Close this dialog and post again to '
    'confirm the updated net.';

/// `ConfirmActionDialog` shows only the top-level message, which for a
/// server `ValidationException(field, error)` is the generic "One or more
/// fields are invalid."; the actual reason is in `fields`. This folds the
/// field reasons into the message so the dialog can show them.
Failure? _withServerReasons(Failure? failure) {
  if (failure is! ValidationFailure) return failure;
  final reasons = failureFieldErrors(failure);
  if (reasons.isEmpty) return failure;
  return Failure.validation(
    message: [
      failure.message,
      ...reasons.values,
      if (reasons.containsKey(_netField)) _reloadedHint,
    ].join('\n'),
    traceId: failure.traceId,
  );
}
