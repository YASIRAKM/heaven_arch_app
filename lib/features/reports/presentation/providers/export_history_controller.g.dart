// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'export_history_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// One page of export history (`GET /exports`), newest first. The page
/// number comes from the URL, so each page is its own instance.

@ProviderFor(ExportHistoryController)
final exportHistoryControllerProvider = ExportHistoryControllerFamily._();

/// One page of export history (`GET /exports`), newest first. The page
/// number comes from the URL, so each page is its own instance.
final class ExportHistoryControllerProvider
    extends $AsyncNotifierProvider<ExportHistoryController, Paged<ExportJob>> {
  /// One page of export history (`GET /exports`), newest first. The page
  /// number comes from the URL, so each page is its own instance.
  ExportHistoryControllerProvider._({
    required ExportHistoryControllerFamily super.from,
    required int super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'exportHistoryControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$exportHistoryControllerHash();

  @override
  String toString() {
    return r'exportHistoryControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ExportHistoryController create() => ExportHistoryController();

  @override
  bool operator ==(Object other) {
    return other is ExportHistoryControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$exportHistoryControllerHash() =>
    r'43bc6b606e0dfa7f6f9bf6131095a1bf2e513cfc';

/// One page of export history (`GET /exports`), newest first. The page
/// number comes from the URL, so each page is its own instance.

final class ExportHistoryControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ExportHistoryController,
          AsyncValue<Paged<ExportJob>>,
          Paged<ExportJob>,
          FutureOr<Paged<ExportJob>>,
          int
        > {
  ExportHistoryControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'exportHistoryControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One page of export history (`GET /exports`), newest first. The page
  /// number comes from the URL, so each page is its own instance.

  ExportHistoryControllerProvider call(int page) =>
      ExportHistoryControllerProvider._(argument: page, from: this);

  @override
  String toString() => r'exportHistoryControllerProvider';
}

/// One page of export history (`GET /exports`), newest first. The page
/// number comes from the URL, so each page is its own instance.

abstract class _$ExportHistoryController
    extends $AsyncNotifier<Paged<ExportJob>> {
  late final _$args = ref.$arg as int;
  int get page => _$args;

  FutureOr<Paged<ExportJob>> build(int page);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<Paged<ExportJob>>, Paged<ExportJob>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Paged<ExportJob>>, Paged<ExportJob>>,
              AsyncValue<Paged<ExportJob>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
