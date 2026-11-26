import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client_removal.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/remove_client_controller.dart';
import 'package:heavens_architecture/shared/widgets/module/form/confirm_action_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';

/// Asks to archive [client]. Completes with what the server did, or null
/// when cancelled.
Future<ClientRemoval?> showRemoveClientDialog(
  BuildContext context, {
  required Client client,
}) => showRecordFormDialog<ClientRemoval>(
  context: context,
  builder: (_) => RemoveClientDialog(client: client),
);

/// Archive confirmation (React "Archive {name}?"). `DELETE /clients/{id}`
/// archives a client with project history and deletes one without, so the
/// message names both outcomes.
class RemoveClientDialog extends ConsumerWidget {
  const RemoveClientDialog({required this.client, super.key});

  final Client client;

  static const message =
      'A client with project history is archived: its history stays '
      'reviewable, and it can no longer be edited or start projects. A client '
      'with no project history is deleted. Neither creates a ledger entry.';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(removeClientControllerProvider, (_, next) {
      if (next case AsyncData(value: final ClientRemoval removal)) {
        Navigator.of(context).pop(removal);
      }
    });
    final state = ref.watch(removeClientControllerProvider);
    final projects = client.projectCount == 1
        ? '1 owned project'
        : '${client.projectCount} owned projects';
    return ConfirmActionDialog(
      title: 'Archive ${client.name}?',
      message: message,
      summary: '${client.name} · $projects',
      confirmLabel: 'Archive client',
      keyGenerator: ref.watch(idempotencyKeyGeneratorProvider),
      isSubmitting: state.isLoading,
      failure: switch (state) {
        AsyncError(error: final Failure failure) => failure,
        _ => null,
      },
      // DELETE /clients/{id} is not idempotent, so the key is not sent.
      onConfirm: (_) => unawaited(
        ref.read(removeClientControllerProvider.notifier).remove(client.id),
      ),
      onCancel: () => Navigator.of(context).pop(),
    );
  }
}
