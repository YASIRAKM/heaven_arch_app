// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'archive_vendor_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Archives a vendor. `AsyncData(false)` is idle, `AsyncData(true)` is done,
/// `AsyncError(Failure)` failed.

@ProviderFor(ArchiveVendorController)
final archiveVendorControllerProvider = ArchiveVendorControllerProvider._();

/// Archives a vendor. `AsyncData(false)` is idle, `AsyncData(true)` is done,
/// `AsyncError(Failure)` failed.
final class ArchiveVendorControllerProvider
    extends $NotifierProvider<ArchiveVendorController, AsyncValue<bool>> {
  /// Archives a vendor. `AsyncData(false)` is idle, `AsyncData(true)` is done,
  /// `AsyncError(Failure)` failed.
  ArchiveVendorControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'archiveVendorControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$archiveVendorControllerHash();

  @$internal
  @override
  ArchiveVendorController create() => ArchiveVendorController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<bool> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<bool>>(value),
    );
  }
}

String _$archiveVendorControllerHash() =>
    r'bd929840fbe2c619e874d5dc516c15ed1010ffb3';

/// Archives a vendor. `AsyncData(false)` is idle, `AsyncData(true)` is done,
/// `AsyncError(Failure)` failed.

abstract class _$ArchiveVendorController extends $Notifier<AsyncValue<bool>> {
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
