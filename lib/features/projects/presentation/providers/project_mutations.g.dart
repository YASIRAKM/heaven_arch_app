// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_mutations.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Creates or edits a project (`POST /clients/{id}/projects`,
/// `PUT /projects/{id}`).

@ProviderFor(ProjectFormController)
final projectFormControllerProvider = ProjectFormControllerProvider._();

/// Creates or edits a project (`POST /clients/{id}/projects`,
/// `PUT /projects/{id}`).
final class ProjectFormControllerProvider
    extends $NotifierProvider<ProjectFormController, AsyncValue<Project?>> {
  /// Creates or edits a project (`POST /clients/{id}/projects`,
  /// `PUT /projects/{id}`).
  ProjectFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'projectFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$projectFormControllerHash();

  @$internal
  @override
  ProjectFormController create() => ProjectFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<Project?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<Project?>>(value),
    );
  }
}

String _$projectFormControllerHash() =>
    r'da9ac5f5a5d1d7cbf6bbba8c49476c5453dce3c5';

/// Creates or edits a project (`POST /clients/{id}/projects`,
/// `PUT /projects/{id}`).

abstract class _$ProjectFormController extends $Notifier<AsyncValue<Project?>> {
  AsyncValue<Project?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Project?>, AsyncValue<Project?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Project?>, AsyncValue<Project?>>,
              AsyncValue<Project?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Reopens a closed project (Owner, audited reason).

@ProviderFor(ReopenProjectController)
final reopenProjectControllerProvider = ReopenProjectControllerProvider._();

/// Reopens a closed project (Owner, audited reason).
final class ReopenProjectControllerProvider
    extends $NotifierProvider<ReopenProjectController, AsyncValue<Project?>> {
  /// Reopens a closed project (Owner, audited reason).
  ReopenProjectControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reopenProjectControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reopenProjectControllerHash();

  @$internal
  @override
  ReopenProjectController create() => ReopenProjectController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<Project?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<Project?>>(value),
    );
  }
}

String _$reopenProjectControllerHash() =>
    r'bdedb392c573e7295e6df543815fd1f0e87c0483';

/// Reopens a closed project (Owner, audited reason).

abstract class _$ReopenProjectController
    extends $Notifier<AsyncValue<Project?>> {
  AsyncValue<Project?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Project?>, AsyncValue<Project?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Project?>, AsyncValue<Project?>>,
              AsyncValue<Project?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Assigns a member to a project.

@ProviderFor(AssignMemberController)
final assignMemberControllerProvider = AssignMemberControllerProvider._();

/// Assigns a member to a project.
final class AssignMemberControllerProvider
    extends
        $NotifierProvider<
          AssignMemberController,
          AsyncValue<ProjectAssignment?>
        > {
  /// Assigns a member to a project.
  AssignMemberControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'assignMemberControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$assignMemberControllerHash();

  @$internal
  @override
  AssignMemberController create() => AssignMemberController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<ProjectAssignment?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<ProjectAssignment?>>(
        value,
      ),
    );
  }
}

String _$assignMemberControllerHash() =>
    r'74a6b56c223f6864946f3497506e7ca5773f4727';

/// Assigns a member to a project.

abstract class _$AssignMemberController
    extends $Notifier<AsyncValue<ProjectAssignment?>> {
  AsyncValue<ProjectAssignment?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<ProjectAssignment?>,
              AsyncValue<ProjectAssignment?>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<ProjectAssignment?>,
                AsyncValue<ProjectAssignment?>
              >,
              AsyncValue<ProjectAssignment?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Removes a member's assignment. Data is the removed user id on success.

@ProviderFor(UnassignMemberController)
final unassignMemberControllerProvider = UnassignMemberControllerProvider._();

/// Removes a member's assignment. Data is the removed user id on success.
final class UnassignMemberControllerProvider
    extends $NotifierProvider<UnassignMemberController, AsyncValue<String?>> {
  /// Removes a member's assignment. Data is the removed user id on success.
  UnassignMemberControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'unassignMemberControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$unassignMemberControllerHash();

  @$internal
  @override
  UnassignMemberController create() => UnassignMemberController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<String?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<String?>>(value),
    );
  }
}

String _$unassignMemberControllerHash() =>
    r'83426954716b2f996e2b30b0bd002ca13cf15362';

/// Removes a member's assignment. Data is the removed user id on success.

abstract class _$UnassignMemberController
    extends $Notifier<AsyncValue<String?>> {
  AsyncValue<String?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<String?>, AsyncValue<String?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<String?>, AsyncValue<String?>>,
              AsyncValue<String?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
