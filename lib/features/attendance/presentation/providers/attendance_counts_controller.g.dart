// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_counts_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Rows per status for the register's period and scope. Keyed by
/// [AttendanceRouteQuery.scope], so changing the status chip or page does
/// not refetch the totals.

@ProviderFor(AttendanceCountsController)
final attendanceCountsControllerProvider = AttendanceCountsControllerFamily._();

/// Rows per status for the register's period and scope. Keyed by
/// [AttendanceRouteQuery.scope], so changing the status chip or page does
/// not refetch the totals.
final class AttendanceCountsControllerProvider
    extends
        $AsyncNotifierProvider<
          AttendanceCountsController,
          AttendanceStatusCounts
        > {
  /// Rows per status for the register's period and scope. Keyed by
  /// [AttendanceRouteQuery.scope], so changing the status chip or page does
  /// not refetch the totals.
  AttendanceCountsControllerProvider._({
    required AttendanceCountsControllerFamily super.from,
    required AttendanceRouteQuery super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'attendanceCountsControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$attendanceCountsControllerHash();

  @override
  String toString() {
    return r'attendanceCountsControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  AttendanceCountsController create() => AttendanceCountsController();

  @override
  bool operator ==(Object other) {
    return other is AttendanceCountsControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$attendanceCountsControllerHash() =>
    r'd1293755fff67808a7a3a89a47b1fcbd225d8e16';

/// Rows per status for the register's period and scope. Keyed by
/// [AttendanceRouteQuery.scope], so changing the status chip or page does
/// not refetch the totals.

final class AttendanceCountsControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          AttendanceCountsController,
          AsyncValue<AttendanceStatusCounts>,
          AttendanceStatusCounts,
          FutureOr<AttendanceStatusCounts>,
          AttendanceRouteQuery
        > {
  AttendanceCountsControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'attendanceCountsControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Rows per status for the register's period and scope. Keyed by
  /// [AttendanceRouteQuery.scope], so changing the status chip or page does
  /// not refetch the totals.

  AttendanceCountsControllerProvider call(AttendanceRouteQuery scope) =>
      AttendanceCountsControllerProvider._(argument: scope, from: this);

  @override
  String toString() => r'attendanceCountsControllerProvider';
}

/// Rows per status for the register's period and scope. Keyed by
/// [AttendanceRouteQuery.scope], so changing the status chip or page does
/// not refetch the totals.

abstract class _$AttendanceCountsController
    extends $AsyncNotifier<AttendanceStatusCounts> {
  late final _$args = ref.$arg as AttendanceRouteQuery;
  AttendanceRouteQuery get scope => _$args;

  FutureOr<AttendanceStatusCounts> build(AttendanceRouteQuery scope);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<AttendanceStatusCounts>, AttendanceStatusCounts>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<AttendanceStatusCounts>,
                AttendanceStatusCounts
              >,
              AsyncValue<AttendanceStatusCounts>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
