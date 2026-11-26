// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fleet_mutation_controllers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Adds or updates a vehicle. Data holds the saved vehicle once the server
/// confirms; null means nothing has been saved in this session yet.

@ProviderFor(VehicleEditorController)
final vehicleEditorControllerProvider = VehicleEditorControllerProvider._();

/// Adds or updates a vehicle. Data holds the saved vehicle once the server
/// confirms; null means nothing has been saved in this session yet.
final class VehicleEditorControllerProvider
    extends $NotifierProvider<VehicleEditorController, AsyncValue<Vehicle?>> {
  /// Adds or updates a vehicle. Data holds the saved vehicle once the server
  /// confirms; null means nothing has been saved in this session yet.
  VehicleEditorControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'vehicleEditorControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$vehicleEditorControllerHash();

  @$internal
  @override
  VehicleEditorController create() => VehicleEditorController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<Vehicle?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<Vehicle?>>(value),
    );
  }
}

String _$vehicleEditorControllerHash() =>
    r'3d50351facd96462c189a6b8db0c883c9a9e49c5';

/// Adds or updates a vehicle. Data holds the saved vehicle once the server
/// confirms; null means nothing has been saved in this session yet.

abstract class _$VehicleEditorController
    extends $Notifier<AsyncValue<Vehicle?>> {
  AsyncValue<Vehicle?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Vehicle?>, AsyncValue<Vehicle?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Vehicle?>, AsyncValue<Vehicle?>>,
              AsyncValue<Vehicle?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Records a new entry (idempotent) or corrects an existing one.

@ProviderFor(VehicleTransactionEditorController)
final vehicleTransactionEditorControllerProvider =
    VehicleTransactionEditorControllerProvider._();

/// Records a new entry (idempotent) or corrects an existing one.
final class VehicleTransactionEditorControllerProvider
    extends
        $NotifierProvider<
          VehicleTransactionEditorController,
          AsyncValue<VehicleTransaction?>
        > {
  /// Records a new entry (idempotent) or corrects an existing one.
  VehicleTransactionEditorControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'vehicleTransactionEditorControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$vehicleTransactionEditorControllerHash();

  @$internal
  @override
  VehicleTransactionEditorController create() =>
      VehicleTransactionEditorController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<VehicleTransaction?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<VehicleTransaction?>>(
        value,
      ),
    );
  }
}

String _$vehicleTransactionEditorControllerHash() =>
    r'f4424f15d8afc1b725c46a8a057026a276c6af49';

/// Records a new entry (idempotent) or corrects an existing one.

abstract class _$VehicleTransactionEditorController
    extends $Notifier<AsyncValue<VehicleTransaction?>> {
  AsyncValue<VehicleTransaction?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<VehicleTransaction?>,
              AsyncValue<VehicleTransaction?>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<VehicleTransaction?>,
                AsyncValue<VehicleTransaction?>
              >,
              AsyncValue<VehicleTransaction?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Voids an entry with a reason. Data is true once the server confirms.

@ProviderFor(VoidVehicleTransactionController)
final voidVehicleTransactionControllerProvider =
    VoidVehicleTransactionControllerProvider._();

/// Voids an entry with a reason. Data is true once the server confirms.
final class VoidVehicleTransactionControllerProvider
    extends
        $NotifierProvider<VoidVehicleTransactionController, AsyncValue<bool>> {
  /// Voids an entry with a reason. Data is true once the server confirms.
  VoidVehicleTransactionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'voidVehicleTransactionControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$voidVehicleTransactionControllerHash();

  @$internal
  @override
  VoidVehicleTransactionController create() =>
      VoidVehicleTransactionController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<bool> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<bool>>(value),
    );
  }
}

String _$voidVehicleTransactionControllerHash() =>
    r'3694f9a7f02ee31f3fdeae882035f3e947044753';

/// Voids an entry with a reason. Data is true once the server confirms.

abstract class _$VoidVehicleTransactionController
    extends $Notifier<AsyncValue<bool>> {
  AsyncValue<bool> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<bool>, AsyncValue<bool>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<bool>, AsyncValue<bool>>,
              AsyncValue<bool>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
