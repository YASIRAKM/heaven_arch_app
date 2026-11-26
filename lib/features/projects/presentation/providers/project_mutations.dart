import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/create_project.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/project_member_params.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/reopen_project.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/update_project.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/projects_providers.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/projects_queries.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'project_mutations.g.dart';

// Write controllers. Each reports idle (data null), in flight (loading),
// success (data with the server's record) and failure (error is the
// Failure). Success is set only after the server confirms, then every read
// that shows the changed data is invalidated.

/// Creates or edits a project (`POST /clients/{id}/projects`,
/// `PUT /projects/{id}`).
@riverpod
class ProjectFormController extends _$ProjectFormController {
  @override
  AsyncValue<Project?> build() => const AsyncData(null);

  Future<void> create({
    required String clientId,
    required ProjectDraft draft,
  }) async {
    state = const AsyncLoading();
    final result = await ref
        .read(createProjectProvider)
        .call(CreateProjectParams(clientId: clientId, draft: draft));
    if (!ref.mounted) return;
    result.fold((failure) => state = AsyncError(failure, StackTrace.current), (
      project,
    ) {
      ref
        ..invalidate(projectsListProvider)
        ..invalidate(projectStatusCountsProvider);
      // Clients and settlement show project credit and status too.
      ref.read(ledgerRevisionProvider.notifier).bump();
      state = AsyncData(project);
    });
  }

  Future<void> update({
    required String projectId,
    required ProjectDraft draft,
  }) async {
    state = const AsyncLoading();
    final result = await ref
        .read(updateProjectProvider)
        .call(UpdateProjectParams(projectId: projectId, draft: draft));
    if (!ref.mounted) return;
    result.fold((failure) => state = AsyncError(failure, StackTrace.current), (
      project,
    ) {
      ref
        ..invalidate(projectDetailProvider(projectId))
        ..invalidate(projectsListProvider)
        ..invalidate(projectStatusCountsProvider);
      // Clients and settlement show project credit and status too.
      ref.read(ledgerRevisionProvider.notifier).bump();
      state = AsyncData(project);
    });
  }

  void reset() => state = const AsyncData(null);
}

/// Reopens a closed project (Owner, audited reason).
@riverpod
class ReopenProjectController extends _$ReopenProjectController {
  @override
  AsyncValue<Project?> build() => const AsyncData(null);

  Future<void> reopen({
    required String projectId,
    required String reason,
  }) async {
    state = const AsyncLoading();
    final result = await ref
        .read(reopenProjectProvider)
        .call(ReopenProjectParams(projectId: projectId, reason: reason));
    if (!ref.mounted) return;
    result.fold((failure) => state = AsyncError(failure, StackTrace.current), (
      project,
    ) {
      ref
        ..invalidate(projectDetailProvider(projectId))
        ..invalidate(projectsListProvider)
        ..invalidate(projectStatusCountsProvider);
      // Clients and settlement show project credit and status too.
      ref.read(ledgerRevisionProvider.notifier).bump();
      state = AsyncData(project);
    });
  }

  void reset() => state = const AsyncData(null);
}

/// Assigns a member to a project.
@riverpod
class AssignMemberController extends _$AssignMemberController {
  @override
  AsyncValue<ProjectAssignment?> build() => const AsyncData(null);

  Future<void> assign({
    required String projectId,
    required String userId,
  }) async {
    state = const AsyncLoading();
    final result = await ref
        .read(assignProjectMemberProvider)
        .call(ProjectMemberParams(projectId: projectId, userId: userId));
    if (!ref.mounted) return;
    result.fold((failure) => state = AsyncError(failure, StackTrace.current), (
      assignment,
    ) {
      ref
        ..invalidate(projectAssignmentsProvider(projectId))
        ..invalidate(projectDetailProvider(projectId));
      state = AsyncData(assignment);
    });
  }

  void reset() => state = const AsyncData(null);
}

/// Removes a member's assignment. Data is the removed user id on success.
@riverpod
class UnassignMemberController extends _$UnassignMemberController {
  @override
  AsyncValue<String?> build() => const AsyncData(null);

  Future<void> unassign({
    required String projectId,
    required String userId,
  }) async {
    state = const AsyncLoading();
    final result = await ref
        .read(unassignProjectMemberProvider)
        .call(ProjectMemberParams(projectId: projectId, userId: userId));
    if (!ref.mounted) return;
    result.fold((failure) => state = AsyncError(failure, StackTrace.current), (
      _,
    ) {
      ref
        ..invalidate(projectAssignmentsProvider(projectId))
        ..invalidate(projectDetailProvider(projectId));
      state = AsyncData(userId);
    });
  }

  void reset() => state = const AsyncData(null);
}
