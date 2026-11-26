// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vendor_editor_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Add and edit vendor. `AsyncData(null)` is idle, loading is in flight,
/// `AsyncData(vendor)` is the saved record, `AsyncError(Failure)` failed.
///
/// When the server posted an opening entry (a non-zero opening balance on
/// create, or a corrected balance or date on edit), the ledger revision is
/// bumped so statements and reports reload.

@ProviderFor(VendorEditorController)
final vendorEditorControllerProvider = VendorEditorControllerProvider._();

/// Add and edit vendor. `AsyncData(null)` is idle, loading is in flight,
/// `AsyncData(vendor)` is the saved record, `AsyncError(Failure)` failed.
///
/// When the server posted an opening entry (a non-zero opening balance on
/// create, or a corrected balance or date on edit), the ledger revision is
/// bumped so statements and reports reload.
final class VendorEditorControllerProvider
    extends $NotifierProvider<VendorEditorController, AsyncValue<Vendor?>> {
  /// Add and edit vendor. `AsyncData(null)` is idle, loading is in flight,
  /// `AsyncData(vendor)` is the saved record, `AsyncError(Failure)` failed.
  ///
  /// When the server posted an opening entry (a non-zero opening balance on
  /// create, or a corrected balance or date on edit), the ledger revision is
  /// bumped so statements and reports reload.
  VendorEditorControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'vendorEditorControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$vendorEditorControllerHash();

  @$internal
  @override
  VendorEditorController create() => VendorEditorController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<Vendor?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<Vendor?>>(value),
    );
  }
}

String _$vendorEditorControllerHash() =>
    r'ea8c5290d6991fadcce9a5c8607b7a7743d61283';

/// Add and edit vendor. `AsyncData(null)` is idle, loading is in flight,
/// `AsyncData(vendor)` is the saved record, `AsyncError(Failure)` failed.
///
/// When the server posted an opening entry (a non-zero opening balance on
/// create, or a corrected balance or date on edit), the ledger revision is
/// bumped so statements and reports reload.

abstract class _$VendorEditorController extends $Notifier<AsyncValue<Vendor?>> {
  AsyncValue<Vendor?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Vendor?>, AsyncValue<Vendor?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Vendor?>, AsyncValue<Vendor?>>,
              AsyncValue<Vendor?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
