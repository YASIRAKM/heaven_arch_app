import 'package:heavens_architecture/core/sync/data_revision.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/projects_repository.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/get_project.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/list_projects.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/reopen_project.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settlement_projects_link.g.dart';

// Cross-feature seam (architecture.md allows another feature's domain only).
// Settlement depends on the Projects repository *interface*; the composition
// root binds it (`lib/app/di/feature_bindings.dart`), so this feature never
// imports the Projects wiring (F15).

/// The Projects repository as Settlement sees it. Bound in
/// `featureBindings`; tests override it or the use cases below.
@riverpod
ProjectsRepository settlementProjectsRepository(Ref ref) =>
    throw UnimplementedError(
      'settlementProjectsRepositoryProvider is bound in featureBindings',
    );

/// `ListProjects` as Settlement sees it (re-plan CR-3).
@riverpod
ListProjects settlementProjectsLister(Ref ref) =>
    ListProjects(ref.watch(settlementProjectsRepositoryProvider));

/// `GetProject` as Settlement sees it.
@riverpod
GetProject settlementProjectGetter(Ref ref) =>
    GetProject(ref.watch(settlementProjectsRepositoryProvider));

/// `ReopenProject` (Owner only) as Settlement sees it.
@riverpod
ReopenProject settlementProjectReopener(Ref ref) =>
    ReopenProject(ref.watch(settlementProjectsRepositoryProvider));

/// Tells the Projects module's reads that a settlement change touched them.
/// A topic covers every project, so other open projects reload too.
/// The shell keeps every branch mounted, so without this the project
/// workspace keeps showing the old status, preview and settlement list.
abstract final class ProjectsSettlementRefresh {
  /// A saved draft adds a snapshot and supersedes earlier drafts.
  static void afterDraftSaved(Ref ref) => _bump(ref, DataTopic.settlements);

  /// Finalize closes the project; reopen makes it active again.
  static void afterProjectStatusChanged(Ref ref) {
    _bump(ref, DataTopic.projects);
    _bump(ref, DataTopic.settlements);
  }

  static void _bump(Ref ref, DataTopic topic) =>
      ref.read(dataRevisionProvider(topic).notifier).bump();
}
