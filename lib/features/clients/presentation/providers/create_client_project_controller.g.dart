// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_client_project_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Starts a project under a client, with the owner fixed by the profile.
///
/// Runs the Projects feature's `CreateProject`, the same use case the
/// Projects module's form uses, so both send one `ProjectRequest`.

@ProviderFor(CreateClientProjectController)
final createClientProjectControllerProvider =
    CreateClientProjectControllerProvider._();

/// Starts a project under a client, with the owner fixed by the profile.
///
/// Runs the Projects feature's `CreateProject`, the same use case the
/// Projects module's form uses, so both send one `ProjectRequest`.
final class CreateClientProjectControllerProvider
    extends $AsyncNotifierProvider<CreateClientProjectController, Project?> {
  /// Starts a project under a client, with the owner fixed by the profile.
  ///
  /// Runs the Projects feature's `CreateProject`, the same use case the
  /// Projects module's form uses, so both send one `ProjectRequest`.
  CreateClientProjectControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createClientProjectControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createClientProjectControllerHash();

  @$internal
  @override
  CreateClientProjectController create() => CreateClientProjectController();
}

String _$createClientProjectControllerHash() =>
    r'76a56a0df1b54d3819f04e65c7b7e21eab6cf976';

/// Starts a project under a client, with the owner fixed by the profile.
///
/// Runs the Projects feature's `CreateProject`, the same use case the
/// Projects module's form uses, so both send one `ProjectRequest`.

abstract class _$CreateClientProjectController
    extends $AsyncNotifier<Project?> {
  FutureOr<Project?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Project?>, Project?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Project?>, Project?>,
              AsyncValue<Project?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
