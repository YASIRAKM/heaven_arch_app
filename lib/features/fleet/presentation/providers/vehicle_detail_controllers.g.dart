// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle_detail_controllers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// One vehicle, by the `:vehicleId` path parameter.

@ProviderFor(VehicleDetailController)
final vehicleDetailControllerProvider = VehicleDetailControllerFamily._();

/// One vehicle, by the `:vehicleId` path parameter.
final class VehicleDetailControllerProvider
    extends $AsyncNotifierProvider<VehicleDetailController, Vehicle> {
  /// One vehicle, by the `:vehicleId` path parameter.
  VehicleDetailControllerProvider._({
    required VehicleDetailControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'vehicleDetailControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$vehicleDetailControllerHash();

  @override
  String toString() {
    return r'vehicleDetailControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  VehicleDetailController create() => VehicleDetailController();

  @override
  bool operator ==(Object other) {
    return other is VehicleDetailControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$vehicleDetailControllerHash() =>
    r'47ac4c9e6f2caa23bbb4ce72d944af7d184e54c4';

/// One vehicle, by the `:vehicleId` path parameter.

final class VehicleDetailControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          VehicleDetailController,
          AsyncValue<Vehicle>,
          Vehicle,
          FutureOr<Vehicle>,
          String
        > {
  VehicleDetailControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'vehicleDetailControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One vehicle, by the `:vehicleId` path parameter.

  VehicleDetailControllerProvider call(String vehicleId) =>
      VehicleDetailControllerProvider._(argument: vehicleId, from: this);

  @override
  String toString() => r'vehicleDetailControllerProvider';
}

/// One vehicle, by the `:vehicleId` path parameter.

abstract class _$VehicleDetailController extends $AsyncNotifier<Vehicle> {
  late final _$args = ref.$arg as String;
  String get vehicleId => _$args;

  FutureOr<Vehicle> build(String vehicleId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Vehicle>, Vehicle>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Vehicle>, Vehicle>,
              AsyncValue<Vehicle>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

/// A vehicle's entries and totals for a period.

@ProviderFor(VehicleLedgerController)
final vehicleLedgerControllerProvider = VehicleLedgerControllerFamily._();

/// A vehicle's entries and totals for a period.
final class VehicleLedgerControllerProvider
    extends $AsyncNotifierProvider<VehicleLedgerController, VehicleLedger> {
  /// A vehicle's entries and totals for a period.
  VehicleLedgerControllerProvider._({
    required VehicleLedgerControllerFamily super.from,
    required VehicleLedgerQuery super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'vehicleLedgerControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$vehicleLedgerControllerHash();

  @override
  String toString() {
    return r'vehicleLedgerControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  VehicleLedgerController create() => VehicleLedgerController();

  @override
  bool operator ==(Object other) {
    return other is VehicleLedgerControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$vehicleLedgerControllerHash() =>
    r'96a4d194ccb388322e5e03431af40c495cd39e40';

/// A vehicle's entries and totals for a period.

final class VehicleLedgerControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          VehicleLedgerController,
          AsyncValue<VehicleLedger>,
          VehicleLedger,
          FutureOr<VehicleLedger>,
          VehicleLedgerQuery
        > {
  VehicleLedgerControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'vehicleLedgerControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// A vehicle's entries and totals for a period.

  VehicleLedgerControllerProvider call(VehicleLedgerQuery query) =>
      VehicleLedgerControllerProvider._(argument: query, from: this);

  @override
  String toString() => r'vehicleLedgerControllerProvider';
}

/// A vehicle's entries and totals for a period.

abstract class _$VehicleLedgerController extends $AsyncNotifier<VehicleLedger> {
  late final _$args = ref.$arg as VehicleLedgerQuery;
  VehicleLedgerQuery get query => _$args;

  FutureOr<VehicleLedger> build(VehicleLedgerQuery query);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<VehicleLedger>, VehicleLedger>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<VehicleLedger>, VehicleLedger>,
              AsyncValue<VehicleLedger>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
