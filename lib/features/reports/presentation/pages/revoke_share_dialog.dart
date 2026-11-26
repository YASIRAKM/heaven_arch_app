import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/reports/domain/entities/share_link.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/report_mutation.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/share_action_controller.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/widgets/module/form/confirm_action_dialog.dart';

/// Confirms revoking a share link (`DELETE /shares/{id}`). Completes with
/// true once the server has revoked it.
class RevokeShareDialog extends ConsumerWidget {
  const RevokeShareDialog({required this.link, super.key});

  final ShareLink link;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(revokeShareControllerProvider, (_, next) {
      if (next is ReportMutationDone<String>) Navigator.of(context).pop(true);
    });
    final state = ref.watch(revokeShareControllerProvider);
    final downloads = link.downloadCount;
    return ConfirmActionDialog(
      title: 'Revoke share link',
      message:
          'The link stops working at once for anyone who has it. A revoked '
          'link cannot be restored; create a new one to share again.',
      summary:
          '${link.label ?? 'Share link'} · $downloads '
          'download${downloads == 1 ? '' : 's'} · expires '
          '${formatDateTime(link.expiresAtUtc)}',
      confirmLabel: 'Revoke link',
      keyGenerator: ref.watch(idempotencyKeyGeneratorProvider),
      isSubmitting: state.isRunning,
      failure: state.failure,
      onConfirm: (_) => unawaited(
        ref.read(revokeShareControllerProvider.notifier).revoke(link.id),
      ),
      onCancel: () => Navigator.of(context).pop(false),
    );
  }
}
