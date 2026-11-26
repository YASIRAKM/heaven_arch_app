// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'equipment_mutation_controllers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Creates (idempotent) or corrects a record. Data holds the saved record
/// once the server confirms; null means nothing saved yet.

@ProviderFor(AssetExpenseEditorController)
final assetExpenseEditorControllerProvider =
    AssetExpenseEditorControllerProvider._();

/// Creates (idempotent) or corrects a record. Data holds the saved record
/// once the server confirms; null means nothing saved yet.
final class AssetExpenseEditorControllerProvider
    extends
        $NotifierProvider<
          AssetExpenseEditorController,
          AsyncValue<AssetExpense?>
        > {
  /// Creates (idempotent) or corrects a record. Data holds the saved record
  /// once the server confirms; null means nothing saved yet.
  AssetExpenseEditorControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'assetExpenseEditorControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$assetExpenseEditorControllerHash();

  @$internal
  @override
  AssetExpenseEditorController create() => AssetExpenseEditorController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<AssetExpense?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<AssetExpense?>>(value),
    );
  }
}

String _$assetExpenseEditorControllerHash() =>
    r'3e56ab1cff0c93a02831f1c7e7a727f84d16afe4';

/// Creates (idempotent) or corrects a record. Data holds the saved record
/// once the server confirms; null means nothing saved yet.

abstract class _$AssetExpenseEditorController
    extends $Notifier<AsyncValue<AssetExpense?>> {
  AsyncValue<AssetExpense?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<AssetExpense?>, AsyncValue<AssetExpense?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AssetExpense?>, AsyncValue<AssetExpense?>>,
              AsyncValue<AssetExpense?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Voids a record with a reason. Data is true once the server confirms.

@ProviderFor(VoidAssetExpenseController)
final voidAssetExpenseControllerProvider =
    VoidAssetExpenseControllerProvider._();

/// Voids a record with a reason. Data is true once the server confirms.
final class VoidAssetExpenseControllerProvider
    extends $NotifierProvider<VoidAssetExpenseController, AsyncValue<bool>> {
  /// Voids a record with a reason. Data is true once the server confirms.
  VoidAssetExpenseControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'voidAssetExpenseControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$voidAssetExpenseControllerHash();

  @$internal
  @override
  VoidAssetExpenseController create() => VoidAssetExpenseController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<bool> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<bool>>(value),
    );
  }
}

String _$voidAssetExpenseControllerHash() =>
    r'52e51df7285c7238c6b68f37287e4db99605b4a6';

/// Voids a record with a reason. Data is true once the server confirms.

abstract class _$VoidAssetExpenseController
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
