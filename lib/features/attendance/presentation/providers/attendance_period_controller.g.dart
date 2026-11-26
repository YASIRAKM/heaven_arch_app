// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_period_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The business's configured first day of the week (`GET /business`).

@ProviderFor(WeekStartController)
final weekStartControllerProvider = WeekStartControllerProvider._();

/// The business's configured first day of the week (`GET /business`).
final class WeekStartControllerProvider
    extends $AsyncNotifierProvider<WeekStartController, int> {
  /// The business's configured first day of the week (`GET /business`).
  WeekStartControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noAutoRetry,
        name: r'weekStartControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$weekStartControllerHash();

  @$internal
  @override
  WeekStartController create() => WeekStartController();
}

String _$weekStartControllerHash() =>
    r'eacfabefb3aeede5ec0bfcd53efca65252aff7a7';

/// The business's configured first day of the week (`GET /business`).

abstract class _$WeekStartController extends $AsyncNotifier<int> {
  FutureOr<int> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<int>, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<int>, int>,
              AsyncValue<int>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// The inclusive dates a view covers: the day itself (daily register, quick
/// entry), or the week containing it under the business's week convention
/// (weekly register, matrix).

@ProviderFor(AttendancePeriodController)
final attendancePeriodControllerProvider = AttendancePeriodControllerFamily._();

/// The inclusive dates a view covers: the day itself (daily register, quick
/// entry), or the week containing it under the business's week convention
/// (weekly register, matrix).
final class AttendancePeriodControllerProvider
    extends
        $AsyncNotifierProvider<AttendancePeriodController, AttendancePeriod> {
  /// The inclusive dates a view covers: the day itself (daily register, quick
  /// entry), or the week containing it under the business's week convention
  /// (weekly register, matrix).
  AttendancePeriodControllerProvider._({
    required AttendancePeriodControllerFamily super.from,
    required (AttendanceView, DateTime) super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'attendancePeriodControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$attendancePeriodControllerHash();

  @override
  String toString() {
    return r'attendancePeriodControllerProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  AttendancePeriodController create() => AttendancePeriodController();

  @override
  bool operator ==(Object other) {
    return other is AttendancePeriodControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$attendancePeriodControllerHash() =>
    r'503bc6a4c77a5c006911a3b6903cb20049e75f14';

/// The inclusive dates a view covers: the day itself (daily register, quick
/// entry), or the week containing it under the business's week convention
/// (weekly register, matrix).

final class AttendancePeriodControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          AttendancePeriodController,
          AsyncValue<AttendancePeriod>,
          AttendancePeriod,
          FutureOr<AttendancePeriod>,
          (AttendanceView, DateTime)
        > {
  AttendancePeriodControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'attendancePeriodControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The inclusive dates a view covers: the day itself (daily register, quick
  /// entry), or the week containing it under the business's week convention
  /// (weekly register, matrix).

  AttendancePeriodControllerProvider call(AttendanceView view, DateTime date) =>
      AttendancePeriodControllerProvider._(argument: (view, date), from: this);

  @override
  String toString() => r'attendancePeriodControllerProvider';
}

/// The inclusive dates a view covers: the day itself (daily register, quick
/// entry), or the week containing it under the business's week convention
/// (weekly register, matrix).

abstract class _$AttendancePeriodController
    extends $AsyncNotifier<AttendancePeriod> {
  late final _$args = ref.$arg as (AttendanceView, DateTime);
  AttendanceView get view => _$args.$1;
  DateTime get date => _$args.$2;

  FutureOr<AttendancePeriod> build(AttendanceView view, DateTime date);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<AttendancePeriod>, AttendancePeriod>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AttendancePeriod>, AttendancePeriod>,
              AsyncValue<AttendancePeriod>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args.$1, _$args.$2));
  }
}
