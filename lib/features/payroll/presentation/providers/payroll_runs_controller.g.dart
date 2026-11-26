// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payroll_runs_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// One page of payroll runs for a status filter, newest week first.

@ProviderFor(PayrollRunsController)
final payrollRunsControllerProvider = PayrollRunsControllerFamily._();

/// One page of payroll runs for a status filter, newest week first.
final class PayrollRunsControllerProvider
    extends $AsyncNotifierProvider<PayrollRunsController, Paged<PayrollRun>> {
  /// One page of payroll runs for a status filter, newest week first.
  PayrollRunsControllerProvider._({
    required PayrollRunsControllerFamily super.from,
    required PayrollRunsQuery super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'payrollRunsControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$payrollRunsControllerHash();

  @override
  String toString() {
    return r'payrollRunsControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PayrollRunsController create() => PayrollRunsController();

  @override
  bool operator ==(Object other) {
    return other is PayrollRunsControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$payrollRunsControllerHash() =>
    r'c499eb37ba151624f481e936e1fed012bc955778';

/// One page of payroll runs for a status filter, newest week first.

final class PayrollRunsControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          PayrollRunsController,
          AsyncValue<Paged<PayrollRun>>,
          Paged<PayrollRun>,
          FutureOr<Paged<PayrollRun>>,
          PayrollRunsQuery
        > {
  PayrollRunsControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'payrollRunsControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One page of payroll runs for a status filter, newest week first.

  PayrollRunsControllerProvider call(PayrollRunsQuery query) =>
      PayrollRunsControllerProvider._(argument: query, from: this);

  @override
  String toString() => r'payrollRunsControllerProvider';
}

/// One page of payroll runs for a status filter, newest week first.

abstract class _$PayrollRunsController
    extends $AsyncNotifier<Paged<PayrollRun>> {
  late final _$args = ref.$arg as PayrollRunsQuery;
  PayrollRunsQuery get query => _$args;

  FutureOr<Paged<PayrollRun>> build(PayrollRunsQuery query);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<Paged<PayrollRun>>, Paged<PayrollRun>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Paged<PayrollRun>>, Paged<PayrollRun>>,
              AsyncValue<Paged<PayrollRun>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
