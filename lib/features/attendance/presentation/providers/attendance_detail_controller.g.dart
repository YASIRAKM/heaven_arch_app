// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_detail_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// One attendance row, re-fetched from the id in the path.

@ProviderFor(AttendanceDetailController)
final attendanceDetailControllerProvider = AttendanceDetailControllerFamily._();

/// One attendance row, re-fetched from the id in the path.
final class AttendanceDetailControllerProvider
    extends
        $AsyncNotifierProvider<AttendanceDetailController, AttendanceRecord> {
  /// One attendance row, re-fetched from the id in the path.
  AttendanceDetailControllerProvider._({
    required AttendanceDetailControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'attendanceDetailControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$attendanceDetailControllerHash();

  @override
  String toString() {
    return r'attendanceDetailControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  AttendanceDetailController create() => AttendanceDetailController();

  @override
  bool operator ==(Object other) {
    return other is AttendanceDetailControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$attendanceDetailControllerHash() =>
    r'08117191934ad517d916b10dbf18eb2971397864';

/// One attendance row, re-fetched from the id in the path.

final class AttendanceDetailControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          AttendanceDetailController,
          AsyncValue<AttendanceRecord>,
          AttendanceRecord,
          FutureOr<AttendanceRecord>,
          String
        > {
  AttendanceDetailControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'attendanceDetailControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One attendance row, re-fetched from the id in the path.

  AttendanceDetailControllerProvider call(String attendanceId) =>
      AttendanceDetailControllerProvider._(argument: attendanceId, from: this);

  @override
  String toString() => r'attendanceDetailControllerProvider';
}

/// One attendance row, re-fetched from the id in the path.

abstract class _$AttendanceDetailController
    extends $AsyncNotifier<AttendanceRecord> {
  late final _$args = ref.$arg as String;
  String get attendanceId => _$args;

  FutureOr<AttendanceRecord> build(String attendanceId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<AttendanceRecord>, AttendanceRecord>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AttendanceRecord>, AttendanceRecord>,
              AsyncValue<AttendanceRecord>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
