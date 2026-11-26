import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/client_editor_controller.dart';
import 'package:heavens_architecture/features/clients/presentation/widgets/client_form_fields.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';

/// Opens the create (no [client]) or edit client form. Completes with the
/// saved client once the server confirms, or null when cancelled.
Future<Client?> showClientFormDialog(BuildContext context, {Client? client}) =>
    showRecordFormDialog<Client>(
      context: context,
      builder: (_) => ClientFormDialog(client: client),
    );

/// Binds [ClientEditorController] to the client form. It closes itself only
/// after the server has saved the client.
class ClientFormDialog extends ConsumerWidget {
  const ClientFormDialog({this.client, super.key});

  final Client? client;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(clientEditorControllerProvider, (_, next) {
      if (next case AsyncData(value: final Client saved)) {
        Navigator.of(context).pop(saved);
      }
    });
    final state = ref.watch(clientEditorControllerProvider);
    final client = this.client;
    return RecordFormDialog(
      title: client == null ? 'Add client' : 'Edit ${client.name}',
      subtitle: client == null
          ? 'Identity, contact, place and notes'
          : 'Prefilled with the saved client details',
      note: 'Saving a client creates no ledger entry.',
      fields: ClientFormFields.all,
      initialValues: client == null
          ? const RecordFormValues.empty()
          : ClientFormFields.initialFrom(client),
      submitLabel: 'Save client',
      keyGenerator: ref.watch(idempotencyKeyGeneratorProvider),
      isSubmitting: state.isLoading,
      failure: switch (state) {
        AsyncError(error: final Failure failure) => failure,
        _ => null,
      },
      onSubmit: (submission) => unawaited(
        ref
            .read(clientEditorControllerProvider.notifier)
            .save(
              ClientFormFields.toInput(submission.values),
              clientId: client?.id,
            ),
      ),
      onCancel: () => Navigator.of(context).pop(),
    );
  }
}
