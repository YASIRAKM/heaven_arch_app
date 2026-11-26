import 'dart:async';

import 'package:heavens_architecture/features/clients/domain/entities/client_removal.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/client_profile_controller.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/clients_list_controller.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/clients_providers.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/projects_module_link.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'remove_client_controller.g.dart';

/// Archives (or, without project history, deletes) a client. The data state
/// carries what the server did.
@riverpod
class RemoveClientController extends _$RemoveClientController {
  @override
  FutureOr<ClientRemoval?> build() => null;

  Future<void> remove(String clientId) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = await ref.read(removeClientProvider).call(clientId);
    if (!ref.mounted) return;
    state = result.match<AsyncValue<ClientRemoval?>>(
      (failure) => AsyncError(failure, StackTrace.current),
      (removal) {
        ref
          ..invalidate(clientsListControllerProvider)
          ..invalidate(activeClientCountControllerProvider);
        ProjectsModuleRefresh.afterClientRemoved(ref);
        // A deleted client no longer exists: refetching its profile would
        // only flash "not found" while the page returns to the list.
        if (removal == ClientRemoval.archived) {
          ref
            ..invalidate(clientProfileControllerProvider(clientId))
            ..invalidate(clientProjectsControllerProvider(clientId));
        }
        return AsyncData(removal);
      },
    );
  }
}
