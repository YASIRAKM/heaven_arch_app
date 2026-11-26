// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settlement_projects_link.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The Projects repository as Settlement sees it. Bound in
/// `featureBindings`; tests override it or the use cases below.

@ProviderFor(settlementProjectsRepository)
final settlementProjectsRepositoryProvider =
    SettlementProjectsRepositoryProvider._();

/// The Projects repository as Settlement sees it. Bound in
/// `featureBindings`; tests override it or the use cases below.

final class SettlementProjectsRepositoryProvider
    extends
        $FunctionalProvider<
          ProjectsRepository,
          ProjectsRepository,
          ProjectsRepository
        >
    with $Provider<ProjectsRepository> {
  /// The Projects repository as Settlement sees it. Bound in
  /// `featureBindings`; tests override it or the use cases below.
  SettlementProjectsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settlementProjectsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settlementProjectsRepositoryHash();

  @$internal
  @override
  $ProviderElement<ProjectsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ProjectsRepository create(Ref ref) {
    return settlementProjectsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProjectsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProjectsRepository>(value),
    );
  }
}

String _$settlementProjectsRepositoryHash() =>
    r'1a84b4644c6b0ced306d89118812caef727a4766';

/// `ListProjects` as Settlement sees it (re-plan CR-3).

@ProviderFor(settlementProjectsLister)
final settlementProjectsListerProvider = SettlementProjectsListerProvider._();

/// `ListProjects` as Settlement sees it (re-plan CR-3).

final class SettlementProjectsListerProvider
    extends $FunctionalProvider<ListProjects, ListProjects, ListProjects>
    with $Provider<ListProjects> {
  /// `ListProjects` as Settlement sees it (re-plan CR-3).
  SettlementProjectsListerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settlementProjectsListerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settlementProjectsListerHash();

  @$internal
  @override
  $ProviderElement<ListProjects> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ListProjects create(Ref ref) {
    return settlementProjectsLister(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ListProjects value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ListProjects>(value),
    );
  }
}

String _$settlementProjectsListerHash() =>
    r'2e76fcee77bf27dffae5e67d876cd363c0f558c7';

/// `GetProject` as Settlement sees it.

@ProviderFor(settlementProjectGetter)
final settlementProjectGetterProvider = SettlementProjectGetterProvider._();

/// `GetProject` as Settlement sees it.

final class SettlementProjectGetterProvider
    extends $FunctionalProvider<GetProject, GetProject, GetProject>
    with $Provider<GetProject> {
  /// `GetProject` as Settlement sees it.
  SettlementProjectGetterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settlementProjectGetterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settlementProjectGetterHash();

  @$internal
  @override
  $ProviderElement<GetProject> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetProject create(Ref ref) {
    return settlementProjectGetter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetProject value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetProject>(value),
    );
  }
}

String _$settlementProjectGetterHash() =>
    r'ae3fc9adc0b836fe4e809fe8f481ed397487e678';

/// `ReopenProject` (Owner only) as Settlement sees it.

@ProviderFor(settlementProjectReopener)
final settlementProjectReopenerProvider = SettlementProjectReopenerProvider._();

/// `ReopenProject` (Owner only) as Settlement sees it.

final class SettlementProjectReopenerProvider
    extends $FunctionalProvider<ReopenProject, ReopenProject, ReopenProject>
    with $Provider<ReopenProject> {
  /// `ReopenProject` (Owner only) as Settlement sees it.
  SettlementProjectReopenerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settlementProjectReopenerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settlementProjectReopenerHash();

  @$internal
  @override
  $ProviderElement<ReopenProject> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ReopenProject create(Ref ref) {
    return settlementProjectReopener(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReopenProject value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReopenProject>(value),
    );
  }
}

String _$settlementProjectReopenerHash() =>
    r'7f09d06645beb9ebfd64ae47287ac830f5786e9d';
