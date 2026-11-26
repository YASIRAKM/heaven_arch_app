// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fleet_list_controllers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Search text and page position for the register, per status filter. The
/// status filter itself lives in the URL (`?status=`), so it is the family
/// argument rather than state.

@ProviderFor(VehicleListQueryController)
final vehicleListQueryControllerProvider = VehicleListQueryControllerFamily._();

/// Search text and page position for the register, per status filter. The
/// status filter itself lives in the URL (`?status=`), so it is the family
/// argument rather than state.
final class VehicleListQueryControllerProvider
    extends $NotifierProvider<VehicleListQueryController, PageRequest> {
  /// Search text and page position for the register, per status filter. The
  /// status filter itself lives in the URL (`?status=`), so it is the family
  /// argument rather than state.
  VehicleListQueryControllerProvider._({
    required VehicleListQueryControllerFamily super.from,
    required VehicleStatus? super.argument,
  }) : super(
         retry: null,
         name: r'vehicleListQueryControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$vehicleListQueryControllerHash();

  @override
  String toString() {
    return r'vehicleListQueryControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  VehicleListQueryController create() => VehicleListQueryController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PageRequest value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PageRequest>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is VehicleListQueryControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$vehicleListQueryControllerHash() =>
    r'4eb1621e4a3b634a44bbbc9cb5123778829dc3e7';

/// Search text and page position for the register, per status filter. The
/// status filter itself lives in the URL (`?status=`), so it is the family
/// argument rather than state.

final class VehicleListQueryControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          VehicleListQueryController,
          PageRequest,
          PageRequest,
          PageRequest,
          VehicleStatus?
        > {
  VehicleListQueryControllerFamily._()
    : super(
        retry: null,
        name: r'vehicleListQueryControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Search text and page position for the register, per status filter. The
  /// status filter itself lives in the URL (`?status=`), so it is the family
  /// argument rather than state.

  VehicleListQueryControllerProvider call(VehicleStatus? status) =>
      VehicleListQueryControllerProvider._(argument: status, from: this);

  @override
  String toString() => r'vehicleListQueryControllerProvider';
}

/// Search text and page position for the register, per status filter. The
/// status filter itself lives in the URL (`?status=`), so it is the family
/// argument rather than state.

abstract class _$VehicleListQueryController extends $Notifier<PageRequest> {
  late final _$args = ref.$arg as VehicleStatus?;
  VehicleStatus? get status => _$args;

  PageRequest build(VehicleStatus? status);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<PageRequest, PageRequest>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PageRequest, PageRequest>,
              PageRequest,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

/// The vehicle register page (`GET /vehicles`). Rebuilds when the query
/// changes, keeping the previous rows visible while it reloads.

@ProviderFor(VehicleListController)
final vehicleListControllerProvider = VehicleListControllerFamily._();

/// The vehicle register page (`GET /vehicles`). Rebuilds when the query
/// changes, keeping the previous rows visible while it reloads.
final class VehicleListControllerProvider
    extends $AsyncNotifierProvider<VehicleListController, Paged<Vehicle>> {
  /// The vehicle register page (`GET /vehicles`). Rebuilds when the query
  /// changes, keeping the previous rows visible while it reloads.
  VehicleListControllerProvider._({
    required VehicleListControllerFamily super.from,
    required VehicleStatus? super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'vehicleListControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$vehicleListControllerHash();

  @override
  String toString() {
    return r'vehicleListControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  VehicleListController create() => VehicleListController();

  @override
  bool operator ==(Object other) {
    return other is VehicleListControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$vehicleListControllerHash() =>
    r'd9b8cb19ab640ecf2bc54d41690606a50cbe6171';

/// The vehicle register page (`GET /vehicles`). Rebuilds when the query
/// changes, keeping the previous rows visible while it reloads.

final class VehicleListControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          VehicleListController,
          AsyncValue<Paged<Vehicle>>,
          Paged<Vehicle>,
          FutureOr<Paged<Vehicle>>,
          VehicleStatus?
        > {
  VehicleListControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'vehicleListControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The vehicle register page (`GET /vehicles`). Rebuilds when the query
  /// changes, keeping the previous rows visible while it reloads.

  VehicleListControllerProvider call(VehicleStatus? status) =>
      VehicleListControllerProvider._(argument: status, from: this);

  @override
  String toString() => r'vehicleListControllerProvider';
}

/// The vehicle register page (`GET /vehicles`). Rebuilds when the query
/// changes, keeping the previous rows visible while it reloads.

abstract class _$VehicleListController extends $AsyncNotifier<Paged<Vehicle>> {
  late final _$args = ref.$arg as VehicleStatus?;
  VehicleStatus? get status => _$args;

  FutureOr<Paged<Vehicle>> build(VehicleStatus? status);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Paged<Vehicle>>, Paged<Vehicle>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Paged<Vehicle>>, Paged<Vehicle>>,
              AsyncValue<Paged<Vehicle>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

/// Count of active vehicles for the register's first metric.

@ProviderFor(ActiveVehicleCountController)
final activeVehicleCountControllerProvider =
    ActiveVehicleCountControllerProvider._();

/// Count of active vehicles for the register's first metric.
final class ActiveVehicleCountControllerProvider
    extends $AsyncNotifierProvider<ActiveVehicleCountController, int> {
  /// Count of active vehicles for the register's first metric.
  ActiveVehicleCountControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'activeVehicleCountControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeVehicleCountControllerHash();

  @$internal
  @override
  ActiveVehicleCountController create() => ActiveVehicleCountController();
}

String _$activeVehicleCountControllerHash() =>
    r'a46b95c779f0938f4020d2ed2cf012026d3dd908';

/// Count of active vehicles for the register's first metric.

abstract class _$ActiveVehicleCountController extends $AsyncNotifier<int> {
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

/// Fleet income, costs and margin for a period (`GET /reports/vehicles`).

@ProviderFor(FleetReportController)
final fleetReportControllerProvider = FleetReportControllerFamily._();

/// Fleet income, costs and margin for a period (`GET /reports/vehicles`).
final class FleetReportControllerProvider
    extends $AsyncNotifierProvider<FleetReportController, FleetReport> {
  /// Fleet income, costs and margin for a period (`GET /reports/vehicles`).
  FleetReportControllerProvider._({
    required FleetReportControllerFamily super.from,
    required FleetPeriod super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'fleetReportControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$fleetReportControllerHash();

  @override
  String toString() {
    return r'fleetReportControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  FleetReportController create() => FleetReportController();

  @override
  bool operator ==(Object other) {
    return other is FleetReportControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$fleetReportControllerHash() =>
    r'f5afce09a0f7958c487eaa980af684f840e50d52';

/// Fleet income, costs and margin for a period (`GET /reports/vehicles`).

final class FleetReportControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          FleetReportController,
          AsyncValue<FleetReport>,
          FleetReport,
          FutureOr<FleetReport>,
          FleetPeriod
        > {
  FleetReportControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'fleetReportControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Fleet income, costs and margin for a period (`GET /reports/vehicles`).

  FleetReportControllerProvider call(FleetPeriod period) =>
      FleetReportControllerProvider._(argument: period, from: this);

  @override
  String toString() => r'fleetReportControllerProvider';
}

/// Fleet income, costs and margin for a period (`GET /reports/vehicles`).

abstract class _$FleetReportController extends $AsyncNotifier<FleetReport> {
  late final _$args = ref.$arg as FleetPeriod;
  FleetPeriod get period => _$args;

  FutureOr<FleetReport> build(FleetPeriod period);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<FleetReport>, FleetReport>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<FleetReport>, FleetReport>,
              AsyncValue<FleetReport>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
