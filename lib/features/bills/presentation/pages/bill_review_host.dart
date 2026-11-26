import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/bills/presentation/providers/bill_actions_controller.dart';
import 'package:heavens_architecture/shared/widgets/module/form/confirm_action_dialog.dart';

/// Confirms "Mark reviewed" (`POST /material-bills/{id}/review`, Draft →
/// Reviewed). Pops with `true` once the server confirms.
class BillReviewHost extends ConsumerWidget {
  const BillReviewHost({
    required this.billId,
    required this.summary,
    super.key,
  });

  final String billId;

  /// "Bill no. · vendor · net", so the reviewer sees what they confirm.
  final String summary;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = billActionsControllerProvider(billId);
    ref.listen(provider, (previous, next) {
      final isReview = ref.read(provider.notifier).action == BillAction.review;
      if (isReview && next.result != null && previous?.result == null) {
        Navigator.of(context).pop(true);
      }
    });
    final state = ref.watch(provider);
    final isReview = ref.read(provider.notifier).action == BillAction.review;
    return ConfirmActionDialog(
      title: 'Mark bill as reviewed',
      message:
          'Confirms that the vendor, project, every line, the returns and '
          'the net calculation were checked against the source. Nothing is '
          'posted, and editing the bill later sends it back to Draft.',
      summary: summary,
      confirmLabel: 'Mark reviewed',
      keyGenerator: ref.read(idempotencyKeyGeneratorProvider),
      isSubmitting: isReview && state.isRunning,
      failure: isReview ? state.failure : null,
      onCancel: () => Navigator.of(context).pop(),
      onConfirm: (_) => unawaited(ref.read(provider.notifier).review()),
    );
  }
}
