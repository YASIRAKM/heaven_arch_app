// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fleet_form_options_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Loads vehicles (first 200), projects (first 200) and active cash
/// accounts for the entry form. Loaded only when a manager opens a form.

@ProviderFor(FleetFormOptionsController)
final fleetFormOptionsControllerProvider =
    FleetFormOptionsControllerProvider._();

/// Loads vehicles (first 200), projects (first 200) and active cash
/// accounts for the entry form. Loaded only when a manager opens a form.
final class FleetFormOptionsControllerProvider
    extends
        $AsyncNotifierProvider<FleetFormOptionsController, FleetFormOptions> {
  /// Loads vehicles (first 200), projects (first 200) and active cash
  /// accounts for the entry form. Loaded only when a manager opens a form.
  FleetFormOptionsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'fleetFormOptionsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fleetFormOptionsControllerHash();

  @$internal
  @override
  FleetFormOptionsController create() => FleetFormOptionsController();
}

String _$fleetFormOptionsControllerHash() =>
    r'a22591d77c3e9b7ea4f17a6087ad5367c495aec7';

/// Loads vehicles (first 200), projects (first 200) and active cash
/// accounts for the entry form. Loaded only when a manager opens a form.

abstract class _$FleetFormOptionsController
    extends $AsyncNotifier<FleetFormOptions> {
  FutureOr<FleetFormOptions> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<FleetFormOptions>, FleetFormOptions>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<FleetFormOptions>, FleetFormOptions>,
              AsyncValue<FleetFormOptions>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
