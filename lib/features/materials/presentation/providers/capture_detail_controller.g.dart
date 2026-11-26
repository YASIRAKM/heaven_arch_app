// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'capture_detail_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The capture on `/operations/materials/:captureId`.

@ProviderFor(captureDetail)
final captureDetailProvider = CaptureDetailFamily._();

/// The capture on `/operations/materials/:captureId`.

final class CaptureDetailProvider
    extends $FunctionalProvider<AsyncValue<Capture>, Capture, FutureOr<Capture>>
    with $FutureModifier<Capture>, $FutureProvider<Capture> {
  /// The capture on `/operations/materials/:captureId`.
  CaptureDetailProvider._({
    required CaptureDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'captureDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$captureDetailHash();

  @override
  String toString() {
    return r'captureDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Capture> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Capture> create(Ref ref) {
    final argument = this.argument as String;
    return captureDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CaptureDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$captureDetailHash() => r'1ec74fbaf09ffb07e286b1738f7189ca15909447';

/// The capture on `/operations/materials/:captureId`.

final class CaptureDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Capture>, String> {
  CaptureDetailFamily._()
    : super(
        retry: noAutoRetry,
        name: r'captureDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The capture on `/operations/materials/:captureId`.

  CaptureDetailProvider call(String captureId) =>
      CaptureDetailProvider._(argument: captureId, from: this);

  @override
  String toString() => r'captureDetailProvider';
}

/// Writes on one capture. Every success refreshes the capture, the lists
/// and the metrics through `DataRevision(materialBills)`; confirming also creates
/// a posted bill, which the bills screens pick up the same way.

@ProviderFor(CaptureDetailController)
final captureDetailControllerProvider = CaptureDetailControllerFamily._();

/// Writes on one capture. Every success refreshes the capture, the lists
/// and the metrics through `DataRevision(materialBills)`; confirming also creates
/// a posted bill, which the bills screens pick up the same way.
final class CaptureDetailControllerProvider
    extends $NotifierProvider<CaptureDetailController, MutationState<Capture>> {
  /// Writes on one capture. Every success refreshes the capture, the lists
  /// and the metrics through `DataRevision(materialBills)`; confirming also creates
  /// a posted bill, which the bills screens pick up the same way.
  CaptureDetailControllerProvider._({
    required CaptureDetailControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'captureDetailControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$captureDetailControllerHash();

  @override
  String toString() {
    return r'captureDetailControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CaptureDetailController create() => CaptureDetailController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MutationState<Capture> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MutationState<Capture>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is CaptureDetailControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$captureDetailControllerHash() =>
    r'f1a62c56521b1729fea626bab91cab5f7376893f';

/// Writes on one capture. Every success refreshes the capture, the lists
/// and the metrics through `DataRevision(materialBills)`; confirming also creates
/// a posted bill, which the bills screens pick up the same way.

final class CaptureDetailControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          CaptureDetailController,
          MutationState<Capture>,
          MutationState<Capture>,
          MutationState<Capture>,
          String
        > {
  CaptureDetailControllerFamily._()
    : super(
        retry: null,
        name: r'captureDetailControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Writes on one capture. Every success refreshes the capture, the lists
  /// and the metrics through `DataRevision(materialBills)`; confirming also creates
  /// a posted bill, which the bills screens pick up the same way.

  CaptureDetailControllerProvider call(String captureId) =>
      CaptureDetailControllerProvider._(argument: captureId, from: this);

  @override
  String toString() => r'captureDetailControllerProvider';
}

/// Writes on one capture. Every success refreshes the capture, the lists
/// and the metrics through `DataRevision(materialBills)`; confirming also creates
/// a posted bill, which the bills screens pick up the same way.

abstract class _$CaptureDetailController
    extends $Notifier<MutationState<Capture>> {
  late final _$args = ref.$arg as String;
  String get captureId => _$args;

  MutationState<Capture> build(String captureId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<MutationState<Capture>, MutationState<Capture>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<MutationState<Capture>, MutationState<Capture>>,
              MutationState<Capture>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
