// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payroll_run_detail_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// One run with its payment lines, read by id from the route.

@ProviderFor(PayrollRunDetailController)
final payrollRunDetailControllerProvider = PayrollRunDetailControllerFamily._();

/// One run with its payment lines, read by id from the route.
final class PayrollRunDetailControllerProvider
    extends
        $AsyncNotifierProvider<PayrollRunDetailController, PayrollRunDetail> {
  /// One run with its payment lines, read by id from the route.
  PayrollRunDetailControllerProvider._({
    required PayrollRunDetailControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'payrollRunDetailControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$payrollRunDetailControllerHash();

  @override
  String toString() {
    return r'payrollRunDetailControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PayrollRunDetailController create() => PayrollRunDetailController();

  @override
  bool operator ==(Object other) {
    return other is PayrollRunDetailControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$payrollRunDetailControllerHash() =>
    r'7b7d0bfb7de4b4271fec4480e224bb9532048e3a';

/// One run with its payment lines, read by id from the route.

final class PayrollRunDetailControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          PayrollRunDetailController,
          AsyncValue<PayrollRunDetail>,
          PayrollRunDetail,
          FutureOr<PayrollRunDetail>,
          String
        > {
  PayrollRunDetailControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'payrollRunDetailControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One run with its payment lines, read by id from the route.

  PayrollRunDetailControllerProvider call(String runId) =>
      PayrollRunDetailControllerProvider._(argument: runId, from: this);

  @override
  String toString() => r'payrollRunDetailControllerProvider';
}

/// One run with its payment lines, read by id from the route.

abstract class _$PayrollRunDetailController
    extends $AsyncNotifier<PayrollRunDetail> {
  late final _$args = ref.$arg as String;
  String get runId => _$args;

  FutureOr<PayrollRunDetail> build(String runId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<PayrollRunDetail>, PayrollRunDetail>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<PayrollRunDetail>, PayrollRunDetail>,
              AsyncValue<PayrollRunDetail>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
