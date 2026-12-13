// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_links.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Reports repository as Dashboard sees it (`F15` composition root).
/// Bound in `lib/app/di/feature_bindings.dart`.

@ProviderFor(dashboardReportsRepository)
final dashboardReportsRepositoryProvider =
    DashboardReportsRepositoryProvider._();

/// Reports repository as Dashboard sees it (`F15` composition root).
/// Bound in `lib/app/di/feature_bindings.dart`.

final class DashboardReportsRepositoryProvider
    extends
        $FunctionalProvider<
          ReportsRepository?,
          ReportsRepository?,
          ReportsRepository?
        >
    with $Provider<ReportsRepository?> {
  /// Reports repository as Dashboard sees it (`F15` composition root).
  /// Bound in `lib/app/di/feature_bindings.dart`.
  DashboardReportsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dashboardReportsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dashboardReportsRepositoryHash();

  @$internal
  @override
  $ProviderElement<ReportsRepository?> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ReportsRepository? create(Ref ref) {
    return dashboardReportsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReportsRepository? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReportsRepository?>(value),
    );
  }
}

String _$dashboardReportsRepositoryHash() =>
    r'e0cf546814e398607c7a4b3fafa161e5ba7db9c2';

/// Projects repository as Dashboard sees it (`F15` composition root).
/// Bound in `lib/app/di/feature_bindings.dart`.

@ProviderFor(dashboardProjectsRepository)
final dashboardProjectsRepositoryProvider =
    DashboardProjectsRepositoryProvider._();

/// Projects repository as Dashboard sees it (`F15` composition root).
/// Bound in `lib/app/di/feature_bindings.dart`.

final class DashboardProjectsRepositoryProvider
    extends
        $FunctionalProvider<
          ProjectsRepository?,
          ProjectsRepository?,
          ProjectsRepository?
        >
    with $Provider<ProjectsRepository?> {
  /// Projects repository as Dashboard sees it (`F15` composition root).
  /// Bound in `lib/app/di/feature_bindings.dart`.
  DashboardProjectsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dashboardProjectsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dashboardProjectsRepositoryHash();

  @$internal
  @override
  $ProviderElement<ProjectsRepository?> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ProjectsRepository? create(Ref ref) {
    return dashboardProjectsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProjectsRepository? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProjectsRepository?>(value),
    );
  }
}

String _$dashboardProjectsRepositoryHash() =>
    r'c37f376ca3d282cfa23b373429ea6a5e4e49d289';
