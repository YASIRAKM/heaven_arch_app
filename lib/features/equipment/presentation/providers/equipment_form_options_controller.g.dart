// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'equipment_form_options_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Loads every form choice. Vehicles and cash accounts are Owner and
/// Administrator reads, so this is loaded only when a manager opens a form.

@ProviderFor(EquipmentFormOptionsController)
final equipmentFormOptionsControllerProvider =
    EquipmentFormOptionsControllerProvider._();

/// Loads every form choice. Vehicles and cash accounts are Owner and
/// Administrator reads, so this is loaded only when a manager opens a form.
final class EquipmentFormOptionsControllerProvider
    extends
        $AsyncNotifierProvider<
          EquipmentFormOptionsController,
          EquipmentFormOptions
        > {
  /// Loads every form choice. Vehicles and cash accounts are Owner and
  /// Administrator reads, so this is loaded only when a manager opens a form.
  EquipmentFormOptionsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'equipmentFormOptionsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$equipmentFormOptionsControllerHash();

  @$internal
  @override
  EquipmentFormOptionsController create() => EquipmentFormOptionsController();
}

String _$equipmentFormOptionsControllerHash() =>
    r'47280d0e74acb3958654103876f985dbd8347b43';

/// Loads every form choice. Vehicles and cash accounts are Owner and
/// Administrator reads, so this is loaded only when a manager opens a form.

abstract class _$EquipmentFormOptionsController
    extends $AsyncNotifier<EquipmentFormOptions> {
  FutureOr<EquipmentFormOptions> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<EquipmentFormOptions>, EquipmentFormOptions>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<EquipmentFormOptions>,
                EquipmentFormOptions
              >,
              AsyncValue<EquipmentFormOptions>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
