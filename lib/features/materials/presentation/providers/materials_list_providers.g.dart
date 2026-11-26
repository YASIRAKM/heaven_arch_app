// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'materials_list_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Today's date, injectable so month boundaries are testable.

@ProviderFor(materialsClock)
final materialsClockProvider = MaterialsClockProvider._();

/// Today's date, injectable so month boundaries are testable.

final class MaterialsClockProvider
    extends
        $FunctionalProvider<
          DateTime Function(),
          DateTime Function(),
          DateTime Function()
        >
    with $Provider<DateTime Function()> {
  /// Today's date, injectable so month boundaries are testable.
  MaterialsClockProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'materialsClockProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$materialsClockHash();

  @$internal
  @override
  $ProviderElement<DateTime Function()> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DateTime Function() create(Ref ref) {
    return materialsClock(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime Function() value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime Function()>(value),
    );
  }
}

String _$materialsClockHash() => r'a93e0e232f8906340157b585d1034820563b694e';

/// One page of bills for the status in the URL, with the search and page
/// from [MaterialsListQueryController].

@ProviderFor(materialsBillsPage)
final materialsBillsPageProvider = MaterialsBillsPageFamily._();

/// One page of bills for the status in the URL, with the search and page
/// from [MaterialsListQueryController].

final class MaterialsBillsPageProvider
    extends
        $FunctionalProvider<
          AsyncValue<Paged<MaterialBill>>,
          Paged<MaterialBill>,
          FutureOr<Paged<MaterialBill>>
        >
    with
        $FutureModifier<Paged<MaterialBill>>,
        $FutureProvider<Paged<MaterialBill>> {
  /// One page of bills for the status in the URL, with the search and page
  /// from [MaterialsListQueryController].
  MaterialsBillsPageProvider._({
    required MaterialsBillsPageFamily super.from,
    required MaterialBillStatus? super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'materialsBillsPageProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$materialsBillsPageHash();

  @override
  String toString() {
    return r'materialsBillsPageProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Paged<MaterialBill>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Paged<MaterialBill>> create(Ref ref) {
    final argument = this.argument as MaterialBillStatus?;
    return materialsBillsPage(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MaterialsBillsPageProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$materialsBillsPageHash() =>
    r'0eb9b15ab2d0f83cf17f155c0932b695f41a53ec';

/// One page of bills for the status in the URL, with the search and page
/// from [MaterialsListQueryController].

final class MaterialsBillsPageFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<Paged<MaterialBill>>,
          MaterialBillStatus?
        > {
  MaterialsBillsPageFamily._()
    : super(
        retry: noAutoRetry,
        name: r'materialsBillsPageProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One page of bills for the status in the URL, with the search and page
  /// from [MaterialsListQueryController].

  MaterialsBillsPageProvider call(MaterialBillStatus? status) =>
      MaterialsBillsPageProvider._(argument: status, from: this);

  @override
  String toString() => r'materialsBillsPageProvider';
}

/// One page of captures for the state in the URL. The API has no capture
/// search, so only the page comes from the query controller.

@ProviderFor(materialsCapturesPage)
final materialsCapturesPageProvider = MaterialsCapturesPageFamily._();

/// One page of captures for the state in the URL. The API has no capture
/// search, so only the page comes from the query controller.

final class MaterialsCapturesPageProvider
    extends
        $FunctionalProvider<
          AsyncValue<Paged<Capture>>,
          Paged<Capture>,
          FutureOr<Paged<Capture>>
        >
    with $FutureModifier<Paged<Capture>>, $FutureProvider<Paged<Capture>> {
  /// One page of captures for the state in the URL. The API has no capture
  /// search, so only the page comes from the query controller.
  MaterialsCapturesPageProvider._({
    required MaterialsCapturesPageFamily super.from,
    required CaptureState? super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'materialsCapturesPageProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$materialsCapturesPageHash();

  @override
  String toString() {
    return r'materialsCapturesPageProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Paged<Capture>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Paged<Capture>> create(Ref ref) {
    final argument = this.argument as CaptureState?;
    return materialsCapturesPage(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MaterialsCapturesPageProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$materialsCapturesPageHash() =>
    r'b3fd8aa0b9855d5bf982815e3d0b9eb87952c06c';

/// One page of captures for the state in the URL. The API has no capture
/// search, so only the page comes from the query controller.

final class MaterialsCapturesPageFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Paged<Capture>>, CaptureState?> {
  MaterialsCapturesPageFamily._()
    : super(
        retry: noAutoRetry,
        name: r'materialsCapturesPageProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One page of captures for the state in the URL. The API has no capture
  /// search, so only the page comes from the query controller.

  MaterialsCapturesPageProvider call(CaptureState? state) =>
      MaterialsCapturesPageProvider._(argument: state, from: this);

  @override
  String toString() => r'materialsCapturesPageProvider';
}

@ProviderFor(materialsMetrics)
final materialsMetricsProvider = MaterialsMetricsProvider._();

final class MaterialsMetricsProvider
    extends
        $FunctionalProvider<
          AsyncValue<MaterialsMetrics>,
          MaterialsMetrics,
          FutureOr<MaterialsMetrics>
        >
    with $FutureModifier<MaterialsMetrics>, $FutureProvider<MaterialsMetrics> {
  MaterialsMetricsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'materialsMetricsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$materialsMetricsHash();

  @$internal
  @override
  $FutureProviderElement<MaterialsMetrics> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<MaterialsMetrics> create(Ref ref) {
    return materialsMetrics(ref);
  }
}

String _$materialsMetricsHash() => r'09dcf75ebd58019da8fbd82ffb549023c5680723';

@ProviderFor(materialVendorOptions)
final materialVendorOptionsProvider = MaterialVendorOptionsProvider._();

final class MaterialVendorOptionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<VendorOption>>,
          List<VendorOption>,
          FutureOr<List<VendorOption>>
        >
    with
        $FutureModifier<List<VendorOption>>,
        $FutureProvider<List<VendorOption>> {
  MaterialVendorOptionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'materialVendorOptionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$materialVendorOptionsHash();

  @$internal
  @override
  $FutureProviderElement<List<VendorOption>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<VendorOption>> create(Ref ref) {
    return materialVendorOptions(ref);
  }
}

String _$materialVendorOptionsHash() =>
    r'd1d47cfacf66e9aef0f275c461aad1575bfbaf15';

@ProviderFor(materialProjectOptions)
final materialProjectOptionsProvider = MaterialProjectOptionsProvider._();

final class MaterialProjectOptionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ProjectOption>>,
          List<ProjectOption>,
          FutureOr<List<ProjectOption>>
        >
    with
        $FutureModifier<List<ProjectOption>>,
        $FutureProvider<List<ProjectOption>> {
  MaterialProjectOptionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'materialProjectOptionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$materialProjectOptionsHash();

  @$internal
  @override
  $FutureProviderElement<List<ProjectOption>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ProjectOption>> create(Ref ref) {
    return materialProjectOptions(ref);
  }
}

String _$materialProjectOptionsHash() =>
    r'436231c541fbbc9a1daf28803b6753c96cce606d';

/// A bill loaded for editing (handoff from Bills review).

@ProviderFor(materialBillForEdit)
final materialBillForEditProvider = MaterialBillForEditFamily._();

/// A bill loaded for editing (handoff from Bills review).

final class MaterialBillForEditProvider
    extends
        $FunctionalProvider<
          AsyncValue<MaterialBill>,
          MaterialBill,
          FutureOr<MaterialBill>
        >
    with $FutureModifier<MaterialBill>, $FutureProvider<MaterialBill> {
  /// A bill loaded for editing (handoff from Bills review).
  MaterialBillForEditProvider._({
    required MaterialBillForEditFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'materialBillForEditProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$materialBillForEditHash();

  @override
  String toString() {
    return r'materialBillForEditProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<MaterialBill> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<MaterialBill> create(Ref ref) {
    final argument = this.argument as String;
    return materialBillForEdit(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MaterialBillForEditProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$materialBillForEditHash() =>
    r'36b4008958296952c2e9bb7ad4e9cef98b8e6e64';

/// A bill loaded for editing (handoff from Bills review).

final class MaterialBillForEditFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<MaterialBill>, String> {
  MaterialBillForEditFamily._()
    : super(
        retry: noAutoRetry,
        name: r'materialBillForEditProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// A bill loaded for editing (handoff from Bills review).

  MaterialBillForEditProvider call(String billId) =>
      MaterialBillForEditProvider._(argument: billId, from: this);

  @override
  String toString() => r'materialBillForEditProvider';
}
