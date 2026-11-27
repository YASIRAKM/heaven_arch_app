// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_detail_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// One employee, re-fetched from the id in the path.

@ProviderFor(EmployeeDetailController)
final employeeDetailControllerProvider = EmployeeDetailControllerFamily._();

/// One employee, re-fetched from the id in the path.
final class EmployeeDetailControllerProvider
    extends $AsyncNotifierProvider<EmployeeDetailController, Employee> {
  /// One employee, re-fetched from the id in the path.
  EmployeeDetailControllerProvider._({
    required EmployeeDetailControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'employeeDetailControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$employeeDetailControllerHash();

  @override
  String toString() {
    return r'employeeDetailControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  EmployeeDetailController create() => EmployeeDetailController();

  @override
  bool operator ==(Object other) {
    return other is EmployeeDetailControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$employeeDetailControllerHash() =>
    r'eabc4f41e72840a6518fbd454eb31291fb0fa5a7';

/// One employee, re-fetched from the id in the path.

final class EmployeeDetailControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          EmployeeDetailController,
          AsyncValue<Employee>,
          Employee,
          FutureOr<Employee>,
          String
        > {
  EmployeeDetailControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'employeeDetailControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One employee, re-fetched from the id in the path.

  EmployeeDetailControllerProvider call(String employeeId) =>
      EmployeeDetailControllerProvider._(argument: employeeId, from: this);

  @override
  String toString() => r'employeeDetailControllerProvider';
}

/// One employee, re-fetched from the id in the path.

abstract class _$EmployeeDetailController extends $AsyncNotifier<Employee> {
  late final _$args = ref.$arg as String;
  String get employeeId => _$args;

  FutureOr<Employee> build(String employeeId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Employee>, Employee>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Employee>, Employee>,
              AsyncValue<Employee>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
