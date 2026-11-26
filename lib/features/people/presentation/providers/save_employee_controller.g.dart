// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_employee_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Creates or edits an employee. `null` data means idle; data holds the
/// employee the server saved; an error holds the `Failure` for the form.

@ProviderFor(SaveEmployeeController)
final saveEmployeeControllerProvider = SaveEmployeeControllerProvider._();

/// Creates or edits an employee. `null` data means idle; data holds the
/// employee the server saved; an error holds the `Failure` for the form.
final class SaveEmployeeControllerProvider
    extends $AsyncNotifierProvider<SaveEmployeeController, Employee?> {
  /// Creates or edits an employee. `null` data means idle; data holds the
  /// employee the server saved; an error holds the `Failure` for the form.
  SaveEmployeeControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saveEmployeeControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saveEmployeeControllerHash();

  @$internal
  @override
  SaveEmployeeController create() => SaveEmployeeController();
}

String _$saveEmployeeControllerHash() =>
    r'e3d0fabaa8f1154cbe199a23291c002797aed90a';

/// Creates or edits an employee. `null` data means idle; data holds the
/// employee the server saved; an error holds the `Failure` for the form.

abstract class _$SaveEmployeeController extends $AsyncNotifier<Employee?> {
  FutureOr<Employee?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Employee?>, Employee?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Employee?>, Employee?>,
              AsyncValue<Employee?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
