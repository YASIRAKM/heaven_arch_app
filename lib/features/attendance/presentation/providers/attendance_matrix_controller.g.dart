// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_matrix_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The weekly matrix for the week containing [scope]'s date, narrowed by its
/// employee and project (status and page do not apply: the matrix shows
/// every status).

@ProviderFor(AttendanceMatrixController)
final attendanceMatrixControllerProvider = AttendanceMatrixControllerFamily._();

/// The weekly matrix for the week containing [scope]'s date, narrowed by its
/// employee and project (status and page do not apply: the matrix shows
/// every status).
final class AttendanceMatrixControllerProvider
    extends
        $AsyncNotifierProvider<AttendanceMatrixController, AttendanceMatrix> {
  /// The weekly matrix for the week containing [scope]'s date, narrowed by its
  /// employee and project (status and page do not apply: the matrix shows
  /// every status).
  AttendanceMatrixControllerProvider._({
    required AttendanceMatrixControllerFamily super.from,
    required AttendanceRouteQuery super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'attendanceMatrixControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$attendanceMatrixControllerHash();

  @override
  String toString() {
    return r'attendanceMatrixControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  AttendanceMatrixController create() => AttendanceMatrixController();

  @override
  bool operator ==(Object other) {
    return other is AttendanceMatrixControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$attendanceMatrixControllerHash() =>
    r'608d05db725ec77cd59f83d4980eac26533268ae';

/// The weekly matrix for the week containing [scope]'s date, narrowed by its
/// employee and project (status and page do not apply: the matrix shows
/// every status).

final class AttendanceMatrixControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          AttendanceMatrixController,
          AsyncValue<AttendanceMatrix>,
          AttendanceMatrix,
          FutureOr<AttendanceMatrix>,
          AttendanceRouteQuery
        > {
  AttendanceMatrixControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'attendanceMatrixControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The weekly matrix for the week containing [scope]'s date, narrowed by its
  /// employee and project (status and page do not apply: the matrix shows
  /// every status).

  AttendanceMatrixControllerProvider call(AttendanceRouteQuery scope) =>
      AttendanceMatrixControllerProvider._(argument: scope, from: this);

  @override
  String toString() => r'attendanceMatrixControllerProvider';
}

/// The weekly matrix for the week containing [scope]'s date, narrowed by its
/// employee and project (status and page do not apply: the matrix shows
/// every status).

abstract class _$AttendanceMatrixController
    extends $AsyncNotifier<AttendanceMatrix> {
  late final _$args = ref.$arg as AttendanceRouteQuery;
  AttendanceRouteQuery get scope => _$args;

  FutureOr<AttendanceMatrix> build(AttendanceRouteQuery scope);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<AttendanceMatrix>, AttendanceMatrix>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AttendanceMatrix>, AttendanceMatrix>,
              AsyncValue<AttendanceMatrix>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
