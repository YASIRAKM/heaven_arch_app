// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_list_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// One page of the directory for [query]. The query comes from the URL, so
/// a filter, search or page change is a new family member and survives a
/// web refresh.

@ProviderFor(EmployeeListController)
final employeeListControllerProvider = EmployeeListControllerFamily._();

/// One page of the directory for [query]. The query comes from the URL, so
/// a filter, search or page change is a new family member and survives a
/// web refresh.
final class EmployeeListControllerProvider
    extends $AsyncNotifierProvider<EmployeeListController, Paged<Employee>> {
  /// One page of the directory for [query]. The query comes from the URL, so
  /// a filter, search or page change is a new family member and survives a
  /// web refresh.
  EmployeeListControllerProvider._({
    required EmployeeListControllerFamily super.from,
    required EmployeeListQuery super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'employeeListControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$employeeListControllerHash();

  @override
  String toString() {
    return r'employeeListControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  EmployeeListController create() => EmployeeListController();

  @override
  bool operator ==(Object other) {
    return other is EmployeeListControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$employeeListControllerHash() =>
    r'618afbfaa7f650411f4510104037c9887d44b942';

/// One page of the directory for [query]. The query comes from the URL, so
/// a filter, search or page change is a new family member and survives a
/// web refresh.

final class EmployeeListControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          EmployeeListController,
          AsyncValue<Paged<Employee>>,
          Paged<Employee>,
          FutureOr<Paged<Employee>>,
          EmployeeListQuery
        > {
  EmployeeListControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'employeeListControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One page of the directory for [query]. The query comes from the URL, so
  /// a filter, search or page change is a new family member and survives a
  /// web refresh.

  EmployeeListControllerProvider call(EmployeeListQuery query) =>
      EmployeeListControllerProvider._(argument: query, from: this);

  @override
  String toString() => r'employeeListControllerProvider';
}

/// One page of the directory for [query]. The query comes from the URL, so
/// a filter, search or page change is a new family member and survives a
/// web refresh.

abstract class _$EmployeeListController
    extends $AsyncNotifier<Paged<Employee>> {
  late final _$args = ref.$arg as EmployeeListQuery;
  EmployeeListQuery get query => _$args;

  FutureOr<Paged<Employee>> build(EmployeeListQuery query);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Paged<Employee>>, Paged<Employee>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Paged<Employee>>, Paged<Employee>>,
              AsyncValue<Paged<Employee>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
