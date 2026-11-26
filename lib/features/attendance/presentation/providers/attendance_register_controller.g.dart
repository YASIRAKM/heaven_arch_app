// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_register_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// One page of the register for [query], which comes from the URL.

@ProviderFor(AttendanceRegisterController)
final attendanceRegisterControllerProvider =
    AttendanceRegisterControllerFamily._();

/// One page of the register for [query], which comes from the URL.
final class AttendanceRegisterControllerProvider
    extends
        $AsyncNotifierProvider<
          AttendanceRegisterController,
          Paged<AttendanceRecord>
        > {
  /// One page of the register for [query], which comes from the URL.
  AttendanceRegisterControllerProvider._({
    required AttendanceRegisterControllerFamily super.from,
    required AttendanceRouteQuery super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'attendanceRegisterControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$attendanceRegisterControllerHash();

  @override
  String toString() {
    return r'attendanceRegisterControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  AttendanceRegisterController create() => AttendanceRegisterController();

  @override
  bool operator ==(Object other) {
    return other is AttendanceRegisterControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$attendanceRegisterControllerHash() =>
    r'7db97c4160139a630de5be5ae37f1b898259f40a';

/// One page of the register for [query], which comes from the URL.

final class AttendanceRegisterControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          AttendanceRegisterController,
          AsyncValue<Paged<AttendanceRecord>>,
          Paged<AttendanceRecord>,
          FutureOr<Paged<AttendanceRecord>>,
          AttendanceRouteQuery
        > {
  AttendanceRegisterControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'attendanceRegisterControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One page of the register for [query], which comes from the URL.

  AttendanceRegisterControllerProvider call(AttendanceRouteQuery query) =>
      AttendanceRegisterControllerProvider._(argument: query, from: this);

  @override
  String toString() => r'attendanceRegisterControllerProvider';
}

/// One page of the register for [query], which comes from the URL.

abstract class _$AttendanceRegisterController
    extends $AsyncNotifier<Paged<AttendanceRecord>> {
  late final _$args = ref.$arg as AttendanceRouteQuery;
  AttendanceRouteQuery get query => _$args;

  FutureOr<Paged<AttendanceRecord>> build(AttendanceRouteQuery query);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<Paged<AttendanceRecord>>,
              Paged<AttendanceRecord>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<Paged<AttendanceRecord>>,
                Paged<AttendanceRecord>
              >,
              AsyncValue<Paged<AttendanceRecord>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
