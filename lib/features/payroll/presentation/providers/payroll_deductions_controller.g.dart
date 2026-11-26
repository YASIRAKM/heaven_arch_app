// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payroll_deductions_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// One page of payroll deductions, newest date first.

@ProviderFor(PayrollDeductionsController)
final payrollDeductionsControllerProvider =
    PayrollDeductionsControllerFamily._();

/// One page of payroll deductions, newest date first.
final class PayrollDeductionsControllerProvider
    extends
        $AsyncNotifierProvider<
          PayrollDeductionsController,
          Paged<PayrollDeduction>
        > {
  /// One page of payroll deductions, newest date first.
  PayrollDeductionsControllerProvider._({
    required PayrollDeductionsControllerFamily super.from,
    required int super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'payrollDeductionsControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$payrollDeductionsControllerHash();

  @override
  String toString() {
    return r'payrollDeductionsControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PayrollDeductionsController create() => PayrollDeductionsController();

  @override
  bool operator ==(Object other) {
    return other is PayrollDeductionsControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$payrollDeductionsControllerHash() =>
    r'97f8121635d18103dd8c2396ff40e3a49befaefa';

/// One page of payroll deductions, newest date first.

final class PayrollDeductionsControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          PayrollDeductionsController,
          AsyncValue<Paged<PayrollDeduction>>,
          Paged<PayrollDeduction>,
          FutureOr<Paged<PayrollDeduction>>,
          int
        > {
  PayrollDeductionsControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'payrollDeductionsControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One page of payroll deductions, newest date first.

  PayrollDeductionsControllerProvider call(int page) =>
      PayrollDeductionsControllerProvider._(argument: page, from: this);

  @override
  String toString() => r'payrollDeductionsControllerProvider';
}

/// One page of payroll deductions, newest date first.

abstract class _$PayrollDeductionsController
    extends $AsyncNotifier<Paged<PayrollDeduction>> {
  late final _$args = ref.$arg as int;
  int get page => _$args;

  FutureOr<Paged<PayrollDeduction>> build(int page);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<Paged<PayrollDeduction>>,
              Paged<PayrollDeduction>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<Paged<PayrollDeduction>>,
                Paged<PayrollDeduction>
              >,
              AsyncValue<Paged<PayrollDeduction>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
