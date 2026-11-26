// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_profile_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The client shown on `/clients/:clientId`.

@ProviderFor(ClientProfileController)
final clientProfileControllerProvider = ClientProfileControllerFamily._();

/// The client shown on `/clients/:clientId`.
final class ClientProfileControllerProvider
    extends $AsyncNotifierProvider<ClientProfileController, Client> {
  /// The client shown on `/clients/:clientId`.
  ClientProfileControllerProvider._({
    required ClientProfileControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'clientProfileControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$clientProfileControllerHash();

  @override
  String toString() {
    return r'clientProfileControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ClientProfileController create() => ClientProfileController();

  @override
  bool operator ==(Object other) {
    return other is ClientProfileControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$clientProfileControllerHash() =>
    r'ce3b2ef03e380f996b7f632c7cae4ba3a2d5116e';

/// The client shown on `/clients/:clientId`.

final class ClientProfileControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ClientProfileController,
          AsyncValue<Client>,
          Client,
          FutureOr<Client>,
          String
        > {
  ClientProfileControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'clientProfileControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The client shown on `/clients/:clientId`.

  ClientProfileControllerProvider call(String clientId) =>
      ClientProfileControllerProvider._(argument: clientId, from: this);

  @override
  String toString() => r'clientProfileControllerProvider';
}

/// The client shown on `/clients/:clientId`.

abstract class _$ClientProfileController extends $AsyncNotifier<Client> {
  late final _$args = ref.$arg as String;
  String get clientId => _$args;

  FutureOr<Client> build(String clientId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Client>, Client>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Client>, Client>,
              AsyncValue<Client>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

/// The owned-projects page number on a client profile. Kept apart from the
/// list so changing page keeps the old rows visible while the next loads.

@ProviderFor(ClientProjectsPage)
final clientProjectsPageProvider = ClientProjectsPageFamily._();

/// The owned-projects page number on a client profile. Kept apart from the
/// list so changing page keeps the old rows visible while the next loads.
final class ClientProjectsPageProvider
    extends $NotifierProvider<ClientProjectsPage, int> {
  /// The owned-projects page number on a client profile. Kept apart from the
  /// list so changing page keeps the old rows visible while the next loads.
  ClientProjectsPageProvider._({
    required ClientProjectsPageFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'clientProjectsPageProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$clientProjectsPageHash();

  @override
  String toString() {
    return r'clientProjectsPageProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ClientProjectsPage create() => ClientProjectsPage();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ClientProjectsPageProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$clientProjectsPageHash() =>
    r'7e66f38d5d71ad0f4cd1510269efeb222149d450';

/// The owned-projects page number on a client profile. Kept apart from the
/// list so changing page keeps the old rows visible while the next loads.

final class ClientProjectsPageFamily extends $Family
    with $ClassFamilyOverride<ClientProjectsPage, int, int, int, String> {
  ClientProjectsPageFamily._()
    : super(
        retry: null,
        name: r'clientProjectsPageProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The owned-projects page number on a client profile. Kept apart from the
  /// list so changing page keeps the old rows visible while the next loads.

  ClientProjectsPageProvider call(String clientId) =>
      ClientProjectsPageProvider._(argument: clientId, from: this);

  @override
  String toString() => r'clientProjectsPageProvider';
}

/// The owned-projects page number on a client profile. Kept apart from the
/// list so changing page keeps the old rows visible while the next loads.

abstract class _$ClientProjectsPage extends $Notifier<int> {
  late final _$args = ref.$arg as String;
  String get clientId => _$args;

  int build(String clientId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

/// One page of the projects a client owns, through the Projects feature's
/// `ListProjects` filtered by owner (`GET /projects?clientId=`). The server's
/// `ListForClientAsync` runs the same query; it only adds a 404 for a missing
/// client, which the profile itself already reports.

@ProviderFor(ClientProjectsController)
final clientProjectsControllerProvider = ClientProjectsControllerFamily._();

/// One page of the projects a client owns, through the Projects feature's
/// `ListProjects` filtered by owner (`GET /projects?clientId=`). The server's
/// `ListForClientAsync` runs the same query; it only adds a 404 for a missing
/// client, which the profile itself already reports.
final class ClientProjectsControllerProvider
    extends $AsyncNotifierProvider<ClientProjectsController, Paged<Project>> {
  /// One page of the projects a client owns, through the Projects feature's
  /// `ListProjects` filtered by owner (`GET /projects?clientId=`). The server's
  /// `ListForClientAsync` runs the same query; it only adds a 404 for a missing
  /// client, which the profile itself already reports.
  ClientProjectsControllerProvider._({
    required ClientProjectsControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'clientProjectsControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$clientProjectsControllerHash();

  @override
  String toString() {
    return r'clientProjectsControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ClientProjectsController create() => ClientProjectsController();

  @override
  bool operator ==(Object other) {
    return other is ClientProjectsControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$clientProjectsControllerHash() =>
    r'a007263856d7defd939d40540b7822effcff6157';

/// One page of the projects a client owns, through the Projects feature's
/// `ListProjects` filtered by owner (`GET /projects?clientId=`). The server's
/// `ListForClientAsync` runs the same query; it only adds a 404 for a missing
/// client, which the profile itself already reports.

final class ClientProjectsControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ClientProjectsController,
          AsyncValue<Paged<Project>>,
          Paged<Project>,
          FutureOr<Paged<Project>>,
          String
        > {
  ClientProjectsControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'clientProjectsControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One page of the projects a client owns, through the Projects feature's
  /// `ListProjects` filtered by owner (`GET /projects?clientId=`). The server's
  /// `ListForClientAsync` runs the same query; it only adds a 404 for a missing
  /// client, which the profile itself already reports.

  ClientProjectsControllerProvider call(String clientId) =>
      ClientProjectsControllerProvider._(argument: clientId, from: this);

  @override
  String toString() => r'clientProjectsControllerProvider';
}

/// One page of the projects a client owns, through the Projects feature's
/// `ListProjects` filtered by owner (`GET /projects?clientId=`). The server's
/// `ListForClientAsync` runs the same query; it only adds a 404 for a missing
/// client, which the profile itself already reports.

abstract class _$ClientProjectsController
    extends $AsyncNotifier<Paged<Project>> {
  late final _$args = ref.$arg as String;
  String get clientId => _$args;

  FutureOr<Paged<Project>> build(String clientId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Paged<Project>>, Paged<Project>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Paged<Project>>, Paged<Project>>,
              AsyncValue<Paged<Project>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
