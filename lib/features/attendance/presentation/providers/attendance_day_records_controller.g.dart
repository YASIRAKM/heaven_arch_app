// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_day_records_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Every row already recorded on [date] that the caller can see, so quick
/// entry can show which employees the server will skip or replace.

@ProviderFor(AttendanceDayRecordsController)
final attendanceDayRecordsControllerProvider =
    AttendanceDayRecordsControllerFamily._();

/// Every row already recorded on [date] that the caller can see, so quick
/// entry can show which employees the server will skip or replace.
final class AttendanceDayRecordsControllerProvider
    extends
        $AsyncNotifierProvider<
          AttendanceDayRecordsController,
          AttendanceRecordSet
        > {
  /// Every row already recorded on [date] that the caller can see, so quick
  /// entry can show which employees the server will skip or replace.
  AttendanceDayRecordsControllerProvider._({
    required AttendanceDayRecordsControllerFamily super.from,
    required DateTime super.argument,
  }) : super(
         retry: noAutoRetry,
         name: r'attendanceDayRecordsControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$attendanceDayRecordsControllerHash();

  @override
  String toString() {
    return r'attendanceDayRecordsControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  AttendanceDayRecordsController create() => AttendanceDayRecordsController();

  @override
  bool operator ==(Object other) {
    return other is AttendanceDayRecordsControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$attendanceDayRecordsControllerHash() =>
    r'4114979bfa1db64bdf39e248cf1501abaa4a6ddc';

/// Every row already recorded on [date] that the caller can see, so quick
/// entry can show which employees the server will skip or replace.

final class AttendanceDayRecordsControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          AttendanceDayRecordsController,
          AsyncValue<AttendanceRecordSet>,
          AttendanceRecordSet,
          FutureOr<AttendanceRecordSet>,
          DateTime
        > {
  AttendanceDayRecordsControllerFamily._()
    : super(
        retry: noAutoRetry,
        name: r'attendanceDayRecordsControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Every row already recorded on [date] that the caller can see, so quick
  /// entry can show which employees the server will skip or replace.

  AttendanceDayRecordsControllerProvider call(DateTime date) =>
      AttendanceDayRecordsControllerProvider._(argument: date, from: this);

  @override
  String toString() => r'attendanceDayRecordsControllerProvider';
}

/// Every row already recorded on [date] that the caller can see, so quick
/// entry can show which employees the server will skip or replace.

abstract class _$AttendanceDayRecordsController
    extends $AsyncNotifier<AttendanceRecordSet> {
  late final _$args = ref.$arg as DateTime;
  DateTime get date => _$args;

  FutureOr<AttendanceRecordSet> build(DateTime date);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<AttendanceRecordSet>, AttendanceRecordSet>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AttendanceRecordSet>, AttendanceRecordSet>,
              AsyncValue<AttendanceRecordSet>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
