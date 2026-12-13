// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Loads live KPIs (`ReportsRepository.dashboard` for Owner/Administrator) and
/// active projects (`ProjectsRepository.listProjects`) for the Dashboard.

@ProviderFor(DashboardController)
final dashboardControllerProvider = DashboardControllerProvider._();

/// Loads live KPIs (`ReportsRepository.dashboard` for Owner/Administrator) and
/// active projects (`ProjectsRepository.listProjects`) for the Dashboard.
final class DashboardControllerProvider
    extends $AsyncNotifierProvider<DashboardController, DashboardSnapshot> {
  /// Loads live KPIs (`ReportsRepository.dashboard` for Owner/Administrator) and
  /// active projects (`ProjectsRepository.listProjects`) for the Dashboard.
  DashboardControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'dashboardControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dashboardControllerHash();

  @$internal
  @override
  DashboardController create() => DashboardController();
}

String _$dashboardControllerHash() =>
    r'be86f6f8333ec16155b02bab40cac7ad90560aec';

/// Loads live KPIs (`ReportsRepository.dashboard` for Owner/Administrator) and
/// active projects (`ProjectsRepository.listProjects`) for the Dashboard.

abstract class _$DashboardController extends $AsyncNotifier<DashboardSnapshot> {
  FutureOr<DashboardSnapshot> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<DashboardSnapshot>, DashboardSnapshot>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<DashboardSnapshot>, DashboardSnapshot>,
              AsyncValue<DashboardSnapshot>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
