// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_editor_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Creates or edits a client.
///
/// State: `AsyncData(null)` idle, `AsyncLoading` in flight, `AsyncError` with
/// the `Failure`, `AsyncData(client)` once the server has saved it.

@ProviderFor(ClientEditorController)
final clientEditorControllerProvider = ClientEditorControllerProvider._();

/// Creates or edits a client.
///
/// State: `AsyncData(null)` idle, `AsyncLoading` in flight, `AsyncError` with
/// the `Failure`, `AsyncData(client)` once the server has saved it.
final class ClientEditorControllerProvider
    extends $AsyncNotifierProvider<ClientEditorController, Client?> {
  /// Creates or edits a client.
  ///
  /// State: `AsyncData(null)` idle, `AsyncLoading` in flight, `AsyncError` with
  /// the `Failure`, `AsyncData(client)` once the server has saved it.
  ClientEditorControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'clientEditorControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$clientEditorControllerHash();

  @$internal
  @override
  ClientEditorController create() => ClientEditorController();
}

String _$clientEditorControllerHash() =>
    r'f78e2624012123ac7f1a954d65b96b6e9fc2678b';

/// Creates or edits a client.
///
/// State: `AsyncData(null)` idle, `AsyncLoading` in flight, `AsyncError` with
/// the `Failure`, `AsyncData(client)` once the server has saved it.

abstract class _$ClientEditorController extends $AsyncNotifier<Client?> {
  FutureOr<Client?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Client?>, Client?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Client?>, Client?>,
              AsyncValue<Client?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
