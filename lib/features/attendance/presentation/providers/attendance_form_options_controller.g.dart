// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_form_options_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Active employees for the record form. Auto-disposed, so each form opens
/// with a fresh list (an employee added in People appears without a reload).

@ProviderFor(AttendanceEmployeeOptionsController)
final attendanceEmployeeOptionsControllerProvider =
    AttendanceEmployeeOptionsControllerProvider._();

/// Active employees for the record form. Auto-disposed, so each form opens
/// with a fresh list (an employee added in People appears without a reload).
final class AttendanceEmployeeOptionsControllerProvider
    extends
        $AsyncNotifierProvider<
          AttendanceEmployeeOptionsController,
          List<AttendanceEmployeeOption>
        > {
  /// Active employees for the record form. Auto-disposed, so each form opens
  /// with a fresh list (an employee added in People appears without a reload).
  AttendanceEmployeeOptionsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'attendanceEmployeeOptionsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$attendanceEmployeeOptionsControllerHash();

  @$internal
  @override
  AttendanceEmployeeOptionsController create() =>
      AttendanceEmployeeOptionsController();
}

String _$attendanceEmployeeOptionsControllerHash() =>
    r'9c534985461966fe19d5a515c7d7a3ad1174b385';

/// Active employees for the record form. Auto-disposed, so each form opens
/// with a fresh list (an employee added in People appears without a reload).

abstract class _$AttendanceEmployeeOptionsController
    extends $AsyncNotifier<List<AttendanceEmployeeOption>> {
  FutureOr<List<AttendanceEmployeeOption>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<AttendanceEmployeeOption>>,
              List<AttendanceEmployeeOption>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<AttendanceEmployeeOption>>,
                List<AttendanceEmployeeOption>
              >,
              AsyncValue<List<AttendanceEmployeeOption>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Projects that accept attendance, for the allocation field.

@ProviderFor(AttendanceProjectOptionsController)
final attendanceProjectOptionsControllerProvider =
    AttendanceProjectOptionsControllerProvider._();

/// Projects that accept attendance, for the allocation field.
final class AttendanceProjectOptionsControllerProvider
    extends
        $AsyncNotifierProvider<
          AttendanceProjectOptionsController,
          List<AttendanceProjectOption>
        > {
  /// Projects that accept attendance, for the allocation field.
  AttendanceProjectOptionsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'attendanceProjectOptionsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$attendanceProjectOptionsControllerHash();

  @$internal
  @override
  AttendanceProjectOptionsController create() =>
      AttendanceProjectOptionsController();
}

String _$attendanceProjectOptionsControllerHash() =>
    r'182f48ac1a7744d705f5e808ba5203c3a1ddbf33';

/// Projects that accept attendance, for the allocation field.

abstract class _$AttendanceProjectOptionsController
    extends $AsyncNotifier<List<AttendanceProjectOption>> {
  FutureOr<List<AttendanceProjectOption>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<AttendanceProjectOption>>,
              List<AttendanceProjectOption>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<AttendanceProjectOption>>,
                List<AttendanceProjectOption>
              >,
              AsyncValue<List<AttendanceProjectOption>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
