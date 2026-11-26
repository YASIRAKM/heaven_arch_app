import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/create_client_project_controller.dart';
import 'package:heavens_architecture/features/clients/presentation/widgets/project_display.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';

/// Opens "Add project" for [client]. Completes with the created project once
/// the server confirms, or null when cancelled.
Future<Project?> showClientProjectFormDialog(
  BuildContext context, {
  required Client client,
}) => showRecordFormDialog<Project>(
  context: context,
  builder: (_) => ClientProjectFormDialog(client: client),
);

/// Binds [CreateClientProjectController] to the Projects module's form
/// fields, with the client owner inherited and locked.
///
/// The field specs and the `ProjectDraft` mapper are the Projects module's
/// own (through [ClientProjectForm]), so the two "Add project" entry points cannot
/// drift apart.
class ClientProjectFormDialog extends ConsumerWidget {
  const ClientProjectFormDialog({required this.client, super.key});

  final Client client;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(createClientProjectControllerProvider, (_, next) {
      if (next case AsyncData(value: final Project created)) {
        Navigator.of(context).pop(created);
      }
    });
    final state = ref.watch(createClientProjectControllerProvider);
    return RecordFormDialog(
      title: 'Add project for ${client.name}',
      subtitle:
          'The owner is inherited from this client profile and cannot be '
          'changed here.',
      note:
          'Total area defaults to ground + first floor when left blank. '
          'Creating a project posts nothing to any ledger.',
      // The locked owner field plus the shared project fields.
      fields: ClientProjectForm.fields(),
      initialValues: ClientProjectForm.initialValues(client),
      submitLabel: 'Create project',
      keyGenerator: ref.watch(idempotencyKeyGeneratorProvider),
      isSubmitting: state.isLoading,
      failure: switch (state) {
        AsyncError(error: final Failure failure) => failure,
        _ => null,
      },
      onSubmit: (submission) => unawaited(
        ref
            .read(createClientProjectControllerProvider.notifier)
            .create(client.id, ClientProjectForm.draftOf(submission.values)),
      ),
      onCancel: () => Navigator.of(context).pop(),
    );
  }
}
