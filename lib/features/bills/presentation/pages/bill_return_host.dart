import 'dart:async';

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/bills/presentation/providers/bill_actions_controller.dart';
import 'package:heavens_architecture/features/bills/presentation/widgets/bill_return_dialog.dart';

/// Records a return against a posted bill. Pops with `true` once the server
/// confirms.
class BillReturnHost extends ConsumerWidget {
  const BillReturnHost({
    required this.billId,
    required this.summary,
    required this.remaining,
    required this.hasProject,
    super.key,
  });

  final String billId;
  final String summary;

  /// The bill's net after returns, as loaded.
  final Decimal remaining;
  final bool hasProject;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = billActionsControllerProvider(billId);
    ref.listen(provider, (previous, next) {
      final isReturn =
          ref.read(provider.notifier).action == BillAction.recordReturn;
      if (isReturn && next.result != null && previous?.result == null) {
        Navigator.of(context).pop(true);
      }
    });
    final state = ref.watch(provider);
    final isReturn =
        ref.read(provider.notifier).action == BillAction.recordReturn;
    return BillReturnDialog(
      summary: summary,
      remaining: remaining,
      hasProject: hasProject,
      initialDate: DateTime.now(),
      keyGenerator: ref.read(idempotencyKeyGeneratorProvider),
      isSubmitting: isReturn && state.isRunning,
      failure: isReturn ? state.failure : null,
      onCancel: () => Navigator.of(context).pop(),
      onSubmit: (input, key) =>
          unawaited(ref.read(provider.notifier).recordReturn(input, key)),
    );
  }
}
