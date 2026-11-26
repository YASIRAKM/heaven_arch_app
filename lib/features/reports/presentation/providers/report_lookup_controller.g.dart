// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_lookup_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The choices for one report filter picker.

@ProviderFor(ReportLookupController)
final reportLookupControllerProvider = ReportLookupControllerFamily._();

/// The choices for one report filter picker.
final class ReportLookupControllerProvider
    extends $AsyncNotifierProvider<ReportLookupController, ReportLookupResult> {
  /// The choices for one report filter picker.
  ReportLookupControllerProvider._({
    required ReportLookupControllerFamily super.from,
    required ReportLookupQuery super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'reportLookupControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$reportLookupControllerHash();

  @override
  String toString() {
    return r'reportLookupControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ReportLookupController create() => ReportLookupController();

  @override
  bool operator ==(Object other) {
    return other is ReportLookupControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$reportLookupControllerHash() =>
    r'61c4d0f5b78b3b62a079cfdbfac1c627ce8d0cb2';

/// The choices for one report filter picker.

final class ReportLookupControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ReportLookupController,
          AsyncValue<ReportLookupResult>,
          ReportLookupResult,
          FutureOr<ReportLookupResult>,
          ReportLookupQuery
        > {
  ReportLookupControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'reportLookupControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The choices for one report filter picker.

  ReportLookupControllerProvider call(ReportLookupQuery query) =>
      ReportLookupControllerProvider._(argument: query, from: this);

  @override
  String toString() => r'reportLookupControllerProvider';
}

/// The choices for one report filter picker.

abstract class _$ReportLookupController
    extends $AsyncNotifier<ReportLookupResult> {
  late final _$args = ref.$arg as ReportLookupQuery;
  ReportLookupQuery get query => _$args;

  FutureOr<ReportLookupResult> build(ReportLookupQuery query);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<ReportLookupResult>, ReportLookupResult>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ReportLookupResult>, ReportLookupResult>,
              AsyncValue<ReportLookupResult>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
