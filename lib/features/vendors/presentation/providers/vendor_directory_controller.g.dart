// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vendor_directory_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(VendorDirectoryQueryController)
final vendorDirectoryQueryControllerProvider =
    VendorDirectoryQueryControllerProvider._();

final class VendorDirectoryQueryControllerProvider
    extends
        $NotifierProvider<
          VendorDirectoryQueryController,
          VendorDirectoryQuery
        > {
  VendorDirectoryQueryControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'vendorDirectoryQueryControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$vendorDirectoryQueryControllerHash();

  @$internal
  @override
  VendorDirectoryQueryController create() => VendorDirectoryQueryController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VendorDirectoryQuery value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VendorDirectoryQuery>(value),
    );
  }
}

String _$vendorDirectoryQueryControllerHash() =>
    r'aba1b44b85c9b1295ea4e42545684d55b94d1e95';

abstract class _$VendorDirectoryQueryController
    extends $Notifier<VendorDirectoryQuery> {
  VendorDirectoryQuery build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<VendorDirectoryQuery, VendorDirectoryQuery>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<VendorDirectoryQuery, VendorDirectoryQuery>,
              VendorDirectoryQuery,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// One page of the directory for the current search and page. Watches the
/// ledger revision because each row shows the server's current payable.

@ProviderFor(vendorDirectory)
final vendorDirectoryProvider = VendorDirectoryFamily._();

/// One page of the directory for the current search and page. Watches the
/// ledger revision because each row shows the server's current payable.

final class VendorDirectoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<Paged<Vendor>>,
          Paged<Vendor>,
          FutureOr<Paged<Vendor>>
        >
    with $FutureModifier<Paged<Vendor>>, $FutureProvider<Paged<Vendor>> {
  /// One page of the directory for the current search and page. Watches the
  /// ledger revision because each row shows the server's current payable.
  VendorDirectoryProvider._({
    required VendorDirectoryFamily super.from,
    required bool super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'vendorDirectoryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$vendorDirectoryHash();

  @override
  String toString() {
    return r'vendorDirectoryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Paged<Vendor>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Paged<Vendor>> create(Ref ref) {
    final argument = this.argument as bool;
    return vendorDirectory(ref, includeArchived: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is VendorDirectoryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$vendorDirectoryHash() => r'20dcae2359ab9f195ae53b9ff18c3a2201f2c771';

/// One page of the directory for the current search and page. Watches the
/// ledger revision because each row shows the server's current payable.

final class VendorDirectoryFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Paged<Vendor>>, bool> {
  VendorDirectoryFamily._()
    : super(
        retry: noAutoRetry,
        name: r'vendorDirectoryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One page of the directory for the current search and page. Watches the
  /// ledger revision because each row shows the server's current payable.

  VendorDirectoryProvider call({required bool includeArchived}) =>
      VendorDirectoryProvider._(argument: includeArchived, from: this);

  @override
  String toString() => r'vendorDirectoryProvider';
}
