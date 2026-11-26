import 'package:heavens_architecture/core/sync/data_revision.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/projects_repository.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/create_project.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/list_projects.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'projects_module_link.g.dart';

// Cross-feature seam (architecture.md allows another feature's domain only).
// Clients depends on the Projects repository *interface*; the composition
// root binds it to the Projects implementation
// (`lib/app/di/feature_bindings.dart`), so this feature never imports the
// Projects wiring (F15).

/// The Projects repository as Clients sees it. Bound in `featureBindings`;
/// tests override it with a fake.
@riverpod
ProjectsRepository clientsProjectsRepository(Ref ref) =>
    throw UnimplementedError(
      'clientsProjectsRepositoryProvider is bound in featureBindings',
    );

/// `ListProjects` as Clients sees it: the Projects domain use case, so the
/// owned-projects card and the Projects list send one query shape.
@riverpod
ListProjects clientProjectsLister(Ref ref) =>
    ListProjects(ref.watch(clientsProjectsRepositoryProvider));

/// `CreateProject` as Clients sees it: the same use case the Projects
/// module's Add project form runs.
@riverpod
CreateProject clientProjectCreator(Ref ref) =>
    CreateProject(ref.watch(clientsProjectsRepositoryProvider));

/// Tells the Projects module's reads that Clients changed records they show.
/// The shell keeps every branch mounted, so without this the Projects
/// screens keep showing the old client data until a reload.
///
/// What each change touches (.NET `ProjectService`, `ClientService`):
/// - the owner picker lists non-archived clients (`GET /clients`), so a
///   create, rename, archive or delete changes it;
/// - project rows and the project detail carry `ClientName`
///   (`p.ToDto(p.Client.Name)`), so a rename changes them.
abstract final class ProjectsModuleRefresh {
  static void afterClientCreated(Ref ref) => _clientsChanged(ref);

  static void afterClientUpdated(Ref ref) {
    _clientsChanged(ref);
    ref.read(dataRevisionProvider(DataTopic.clientNames).notifier).bump();
  }

  static void afterClientRemoved(Ref ref) => _clientsChanged(ref);

  /// A new project adds a row and changes the status counts.
  static void afterProjectCreated(Ref ref) =>
      ref.read(dataRevisionProvider(DataTopic.projects).notifier).bump();

  static void _clientsChanged(Ref ref) =>
      ref.read(dataRevisionProvider(DataTopic.clients).notifier).bump();
}
