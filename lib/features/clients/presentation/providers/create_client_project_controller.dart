import 'dart:async';

import 'package:heavens_architecture/features/clients/presentation/providers/client_profile_controller.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/clients_list_controller.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/projects_module_link.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/create_project.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'create_client_project_controller.g.dart';

/// Starts a project under a client, with the owner fixed by the profile.
///
/// Runs the Projects feature's `CreateProject`, the same use case the
/// Projects module's form uses, so both send one `ProjectRequest`.
@riverpod
class CreateClientProjectController extends _$CreateClientProjectController {
  @override
  FutureOr<Project?> build() => null;

  Future<void> create(String clientId, ProjectDraft draft) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = await ref
        .read(clientProjectCreatorProvider)
        .call(CreateProjectParams(clientId: clientId, draft: draft));
    if (!ref.mounted) return;
    state = result.match<AsyncValue<Project?>>(
      (failure) => AsyncError(failure, StackTrace.current),
      (project) {
        // The shell keeps every branch mounted, so the Projects module's
        // list and status counts would otherwise show the old rows.
        ref
          ..invalidate(clientProjectsControllerProvider(clientId))
          ..invalidate(clientProfileControllerProvider(clientId))
          ..invalidate(clientsListControllerProvider);
        ProjectsModuleRefresh.afterProjectCreated(ref);
        return AsyncData(project);
      },
    );
  }
}
