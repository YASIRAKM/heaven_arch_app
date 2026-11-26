// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'archive_employee_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Deactivates and archives an employee. Data `true` means the server
/// confirmed; the page then leaves the (now archived) record.

@ProviderFor(ArchiveEmployeeController)
final archiveEmployeeControllerProvider = ArchiveEmployeeControllerProvider._();

/// Deactivates and archives an employee. Data `true` means the server
/// confirmed; the page then leaves the (now archived) record.
final class ArchiveEmployeeControllerProvider
    extends $AsyncNotifierProvider<ArchiveEmployeeController, bool> {
  /// Deactivates and archives an employee. Data `true` means the server
  /// confirmed; the page then leaves the (now archived) record.
  ArchiveEmployeeControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'archiveEmployeeControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$archiveEmployeeControllerHash();

  @$internal
  @override
  ArchiveEmployeeController create() => ArchiveEmployeeController();
}

String _$archiveEmployeeControllerHash() =>
    r'5ce6ba7e4ffdefa9db44c4530efd20098bfeabc7';

/// Deactivates and archives an employee. Data `true` means the server
/// confirmed; the page then leaves the (now archived) record.

abstract class _$ArchiveEmployeeController extends $AsyncNotifier<bool> {
  FutureOr<bool> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<bool>, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<bool>, bool>,
              AsyncValue<bool>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
