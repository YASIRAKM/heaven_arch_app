// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_preview_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Loads one report for the preview. Read-only; a new filter is a new
/// [ReportPreviewRequest] and therefore a new provider instance.

@ProviderFor(ReportPreviewController)
final reportPreviewControllerProvider = ReportPreviewControllerFamily._();

/// Loads one report for the preview. Read-only; a new filter is a new
/// [ReportPreviewRequest] and therefore a new provider instance.
final class ReportPreviewControllerProvider
    extends $AsyncNotifierProvider<ReportPreviewController, ReportResult> {
  /// Loads one report for the preview. Read-only; a new filter is a new
  /// [ReportPreviewRequest] and therefore a new provider instance.
  ReportPreviewControllerProvider._({
    required ReportPreviewControllerFamily super.from,
    required ReportPreviewRequest super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'reportPreviewControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$reportPreviewControllerHash();

  @override
  String toString() {
    return r'reportPreviewControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ReportPreviewController create() => ReportPreviewController();

  @override
  bool operator ==(Object other) {
    return other is ReportPreviewControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$reportPreviewControllerHash() =>
    r'55dc01187431696b558e40b4fbf0903c92968e57';

/// Loads one report for the preview. Read-only; a new filter is a new
/// [ReportPreviewRequest] and therefore a new provider instance.

final class ReportPreviewControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ReportPreviewController,
          AsyncValue<ReportResult>,
          ReportResult,
          FutureOr<ReportResult>,
          ReportPreviewRequest
        > {
  ReportPreviewControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'reportPreviewControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Loads one report for the preview. Read-only; a new filter is a new
  /// [ReportPreviewRequest] and therefore a new provider instance.

  ReportPreviewControllerProvider call(ReportPreviewRequest request) =>
      ReportPreviewControllerProvider._(argument: request, from: this);

  @override
  String toString() => r'reportPreviewControllerProvider';
}

/// Loads one report for the preview. Read-only; a new filter is a new
/// [ReportPreviewRequest] and therefore a new provider instance.

abstract class _$ReportPreviewController extends $AsyncNotifier<ReportResult> {
  late final _$args = ref.$arg as ReportPreviewRequest;
  ReportPreviewRequest get request => _$args;

  FutureOr<ReportResult> build(ReportPreviewRequest request);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<ReportResult>, ReportResult>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ReportResult>, ReportResult>,
              AsyncValue<ReportResult>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
