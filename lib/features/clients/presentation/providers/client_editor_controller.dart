import 'dart:async';

import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client_input.dart';
import 'package:heavens_architecture/features/clients/domain/usecases/update_client.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/client_profile_controller.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/clients_list_controller.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/clients_providers.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/projects_module_link.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'client_editor_controller.g.dart';

/// Creates or edits a client.
///
/// State: `AsyncData(null)` idle, `AsyncLoading` in flight, `AsyncError` with
/// the `Failure`, `AsyncData(client)` once the server has saved it.
@riverpod
class ClientEditorController extends _$ClientEditorController {
  @override
  FutureOr<Client?> build() => null;

  /// Creates a client, or updates [clientId] when given.
  Future<void> save(ClientInput input, {String? clientId}) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = clientId == null
        ? await ref.read(createClientProvider).call(input)
        : await ref
              .read(updateClientProvider)
              .call(UpdateClientParams(clientId: clientId, input: input));
    if (!ref.mounted) return;
    state = result.match<AsyncValue<Client?>>(
      (failure) => AsyncError(failure, StackTrace.current),
      (client) {
        ref
          ..invalidate(clientsListControllerProvider)
          ..invalidate(activeClientCountControllerProvider);
        if (clientId == null) {
          ProjectsModuleRefresh.afterClientCreated(ref);
        } else {
          ref.invalidate(clientProfileControllerProvider(clientId));
          ProjectsModuleRefresh.afterClientUpdated(ref);
        }
        return AsyncData(client);
      },
    );
  }
}
