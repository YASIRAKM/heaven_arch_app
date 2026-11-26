// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'projects_module_link.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The Projects repository as Clients sees it. Bound in `featureBindings`;
/// tests override it with a fake.

@ProviderFor(clientsProjectsRepository)
final clientsProjectsRepositoryProvider = ClientsProjectsRepositoryProvider._();

/// The Projects repository as Clients sees it. Bound in `featureBindings`;
/// tests override it with a fake.

final class ClientsProjectsRepositoryProvider
    extends
        $FunctionalProvider<
          ProjectsRepository,
          ProjectsRepository,
          ProjectsRepository
        >
    with $Provider<ProjectsRepository> {
  /// The Projects repository as Clients sees it. Bound in `featureBindings`;
  /// tests override it with a fake.
  ClientsProjectsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'clientsProjectsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$clientsProjectsRepositoryHash();

  @$internal
  @override
  $ProviderElement<ProjectsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ProjectsRepository create(Ref ref) {
    return clientsProjectsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProjectsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProjectsRepository>(value),
    );
  }
}

String _$clientsProjectsRepositoryHash() =>
    r'cb17e16a4019576a2ff2172840d16f1908d8e33e';

/// `ListProjects` as Clients sees it: the Projects domain use case, so the
/// owned-projects card and the Projects list send one query shape.

@ProviderFor(clientProjectsLister)
final clientProjectsListerProvider = ClientProjectsListerProvider._();

/// `ListProjects` as Clients sees it: the Projects domain use case, so the
/// owned-projects card and the Projects list send one query shape.

final class ClientProjectsListerProvider
    extends $FunctionalProvider<ListProjects, ListProjects, ListProjects>
    with $Provider<ListProjects> {
  /// `ListProjects` as Clients sees it: the Projects domain use case, so the
  /// owned-projects card and the Projects list send one query shape.
  ClientProjectsListerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'clientProjectsListerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$clientProjectsListerHash();

  @$internal
  @override
  $ProviderElement<ListProjects> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ListProjects create(Ref ref) {
    return clientProjectsLister(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ListProjects value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ListProjects>(value),
    );
  }
}

String _$clientProjectsListerHash() =>
    r'027b467e41207619c1e1a256c2cdac276bc49667';

/// `CreateProject` as Clients sees it: the same use case the Projects
/// module's Add project form runs.

@ProviderFor(clientProjectCreator)
final clientProjectCreatorProvider = ClientProjectCreatorProvider._();

/// `CreateProject` as Clients sees it: the same use case the Projects
/// module's Add project form runs.

final class ClientProjectCreatorProvider
    extends $FunctionalProvider<CreateProject, CreateProject, CreateProject>
    with $Provider<CreateProject> {
  /// `CreateProject` as Clients sees it: the same use case the Projects
  /// module's Add project form runs.
  ClientProjectCreatorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'clientProjectCreatorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$clientProjectCreatorHash();

  @$internal
  @override
  $ProviderElement<CreateProject> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CreateProject create(Ref ref) {
    return clientProjectCreator(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CreateProject value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CreateProject>(value),
    );
  }
}

String _$clientProjectCreatorHash() =>
    r'45e001151d1e6a0d629c4dc406ca6e4fe7685458';
