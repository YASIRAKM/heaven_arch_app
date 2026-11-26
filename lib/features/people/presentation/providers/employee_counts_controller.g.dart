// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_counts_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Active and inactive totals for the directory metrics.

@ProviderFor(EmployeeCountsController)
final employeeCountsControllerProvider = EmployeeCountsControllerProvider._();

/// Active and inactive totals for the directory metrics.
final class EmployeeCountsControllerProvider
    extends $AsyncNotifierProvider<EmployeeCountsController, EmployeeCounts> {
  /// Active and inactive totals for the directory metrics.
  EmployeeCountsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'employeeCountsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$employeeCountsControllerHash();

  @$internal
  @override
  EmployeeCountsController create() => EmployeeCountsController();
}

String _$employeeCountsControllerHash() =>
    r'b27876aee48ad8c1a8c66531f62e47abde032a42';

/// Active and inactive totals for the directory metrics.

abstract class _$EmployeeCountsController
    extends $AsyncNotifier<EmployeeCounts> {
  FutureOr<EmployeeCounts> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<EmployeeCounts>, EmployeeCounts>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<EmployeeCounts>, EmployeeCounts>,
              AsyncValue<EmployeeCounts>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
