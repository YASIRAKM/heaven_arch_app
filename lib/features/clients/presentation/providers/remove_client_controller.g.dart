// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'remove_client_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Archives (or, without project history, deletes) a client. The data state
/// carries what the server did.

@ProviderFor(RemoveClientController)
final removeClientControllerProvider = RemoveClientControllerProvider._();

/// Archives (or, without project history, deletes) a client. The data state
/// carries what the server did.
final class RemoveClientControllerProvider
    extends $AsyncNotifierProvider<RemoveClientController, ClientRemoval?> {
  /// Archives (or, without project history, deletes) a client. The data state
  /// carries what the server did.
  RemoveClientControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'removeClientControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$removeClientControllerHash();

  @$internal
  @override
  RemoveClientController create() => RemoveClientController();
}

String _$removeClientControllerHash() =>
    r'f36ef3e9346281802d6dc795de28a27840d5cd51';

/// Archives (or, without project history, deletes) a client. The data state
/// carries what the server did.

abstract class _$RemoveClientController extends $AsyncNotifier<ClientRemoval?> {
  FutureOr<ClientRemoval?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<ClientRemoval?>, ClientRemoval?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ClientRemoval?>, ClientRemoval?>,
              AsyncValue<ClientRemoval?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
