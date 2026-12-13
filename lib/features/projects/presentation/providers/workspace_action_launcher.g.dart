// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workspace_action_launcher.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Bound in `lib/app/di/feature_bindings.dart`.

@ProviderFor(workspaceActionLauncher)
final workspaceActionLauncherProvider = WorkspaceActionLauncherProvider._();

/// Bound in `lib/app/di/feature_bindings.dart`.

final class WorkspaceActionLauncherProvider
    extends
        $FunctionalProvider<
          WorkspaceActionLauncher?,
          WorkspaceActionLauncher?,
          WorkspaceActionLauncher?
        >
    with $Provider<WorkspaceActionLauncher?> {
  /// Bound in `lib/app/di/feature_bindings.dart`.
  WorkspaceActionLauncherProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'workspaceActionLauncherProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$workspaceActionLauncherHash();

  @$internal
  @override
  $ProviderElement<WorkspaceActionLauncher?> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WorkspaceActionLauncher? create(Ref ref) {
    return workspaceActionLauncher(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WorkspaceActionLauncher? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WorkspaceActionLauncher?>(value),
    );
  }
}

String _$workspaceActionLauncherHash() =>
    r'3ac9e8bb98b4ba657612627b11de37fe5268c72b';
