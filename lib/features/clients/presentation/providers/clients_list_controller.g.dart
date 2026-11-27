// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clients_list_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// One page of the client directory for the filter, search and page in the
/// URL. A new URL is a new instance, so the args are the list state.

@ProviderFor(ClientsListController)
final clientsListControllerProvider = ClientsListControllerFamily._();

/// One page of the client directory for the filter, search and page in the
/// URL. A new URL is a new instance, so the args are the list state.
final class ClientsListControllerProvider
    extends $AsyncNotifierProvider<ClientsListController, Paged<Client>> {
  /// One page of the client directory for the filter, search and page in the
  /// URL. A new URL is a new instance, so the args are the list state.
  ClientsListControllerProvider._({
    required ClientsListControllerFamily super.from,
    required ClientsListArgs super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'clientsListControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$clientsListControllerHash();

  @override
  String toString() {
    return r'clientsListControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ClientsListController create() => ClientsListController();

  @override
  bool operator ==(Object other) {
    return other is ClientsListControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$clientsListControllerHash() =>
    r'2a1878f124701dbfcf9af1abb721102c185359a1';

/// One page of the client directory for the filter, search and page in the
/// URL. A new URL is a new instance, so the args are the list state.

final class ClientsListControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ClientsListController,
          AsyncValue<Paged<Client>>,
          Paged<Client>,
          FutureOr<Paged<Client>>,
          ClientsListArgs
        > {
  ClientsListControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'clientsListControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One page of the client directory for the filter, search and page in the
  /// URL. A new URL is a new instance, so the args are the list state.

  ClientsListControllerProvider call(ClientsListArgs args) =>
      ClientsListControllerProvider._(argument: args, from: this);

  @override
  String toString() => r'clientsListControllerProvider';
}

/// One page of the client directory for the filter, search and page in the
/// URL. A new URL is a new instance, so the args are the list state.

abstract class _$ClientsListController extends $AsyncNotifier<Paged<Client>> {
  late final _$args = ref.$arg as ClientsListArgs;
  ClientsListArgs get args => _$args;

  FutureOr<Paged<Client>> build(ClientsListArgs args);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Paged<Client>>, Paged<Client>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Paged<Client>>, Paged<Client>>,
              AsyncValue<Paged<Client>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

/// Count of non-archived clients the member can see, for the "Active
/// clients" metric. Asks for a one-row page and reads `totalCount`.

@ProviderFor(ActiveClientCountController)
final activeClientCountControllerProvider =
    ActiveClientCountControllerProvider._();

/// Count of non-archived clients the member can see, for the "Active
/// clients" metric. Asks for a one-row page and reads `totalCount`.
final class ActiveClientCountControllerProvider
    extends $AsyncNotifierProvider<ActiveClientCountController, int> {
  /// Count of non-archived clients the member can see, for the "Active
  /// clients" metric. Asks for a one-row page and reads `totalCount`.
  ActiveClientCountControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'activeClientCountControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeClientCountControllerHash();

  @$internal
  @override
  ActiveClientCountController create() => ActiveClientCountController();
}

String _$activeClientCountControllerHash() =>
    r'3f94fd178c47cda71886a3694b48483c9671cec0';

/// Count of non-archived clients the member can see, for the "Active
/// clients" metric. Asks for a one-row page and reads `totalCount`.

abstract class _$ActiveClientCountController extends $AsyncNotifier<int> {
  FutureOr<int> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<int>, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<int>, int>,
              AsyncValue<int>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
