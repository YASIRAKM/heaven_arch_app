// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_attendance_bulk_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Quick entry's save (`POST /attendance/bulk`) for the day [date]. `null`
/// data is idle; data is the result the server confirmed; an error holds the
/// `Failure` for the screen, which keeps the user's input. Keyed by date so
/// a result or failure never shows against another day.

@ProviderFor(RecordAttendanceBulkController)
final recordAttendanceBulkControllerProvider =
    RecordAttendanceBulkControllerFamily._();

/// Quick entry's save (`POST /attendance/bulk`) for the day [date]. `null`
/// data is idle; data is the result the server confirmed; an error holds the
/// `Failure` for the screen, which keeps the user's input. Keyed by date so
/// a result or failure never shows against another day.
final class RecordAttendanceBulkControllerProvider
    extends
        $AsyncNotifierProvider<
          RecordAttendanceBulkController,
          AttendanceBulkResult?
        > {
  /// Quick entry's save (`POST /attendance/bulk`) for the day [date]. `null`
  /// data is idle; data is the result the server confirmed; an error holds the
  /// `Failure` for the screen, which keeps the user's input. Keyed by date so
  /// a result or failure never shows against another day.
  RecordAttendanceBulkControllerProvider._({
    required RecordAttendanceBulkControllerFamily super.from,
    required DateTime super.argument,
  }) : super(
         retry: null,
         name: r'recordAttendanceBulkControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$recordAttendanceBulkControllerHash();

  @override
  String toString() {
    return r'recordAttendanceBulkControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  RecordAttendanceBulkController create() => RecordAttendanceBulkController();

  @override
  bool operator ==(Object other) {
    return other is RecordAttendanceBulkControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$recordAttendanceBulkControllerHash() =>
    r'218b2bfb218b2ca03ce87f8f9f7b1b37944f419e';

/// Quick entry's save (`POST /attendance/bulk`) for the day [date]. `null`
/// data is idle; data is the result the server confirmed; an error holds the
/// `Failure` for the screen, which keeps the user's input. Keyed by date so
/// a result or failure never shows against another day.

final class RecordAttendanceBulkControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          RecordAttendanceBulkController,
          AsyncValue<AttendanceBulkResult?>,
          AttendanceBulkResult?,
          FutureOr<AttendanceBulkResult?>,
          DateTime
        > {
  RecordAttendanceBulkControllerFamily._()
    : super(
        retry: null,
        name: r'recordAttendanceBulkControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Quick entry's save (`POST /attendance/bulk`) for the day [date]. `null`
  /// data is idle; data is the result the server confirmed; an error holds the
  /// `Failure` for the screen, which keeps the user's input. Keyed by date so
  /// a result or failure never shows against another day.

  RecordAttendanceBulkControllerProvider call(DateTime date) =>
      RecordAttendanceBulkControllerProvider._(argument: date, from: this);

  @override
  String toString() => r'recordAttendanceBulkControllerProvider';
}

/// Quick entry's save (`POST /attendance/bulk`) for the day [date]. `null`
/// data is idle; data is the result the server confirmed; an error holds the
/// `Failure` for the screen, which keeps the user's input. Keyed by date so
/// a result or failure never shows against another day.

abstract class _$RecordAttendanceBulkController
    extends $AsyncNotifier<AttendanceBulkResult?> {
  late final _$args = ref.$arg as DateTime;
  DateTime get date => _$args;

  FutureOr<AttendanceBulkResult?> build(DateTime date);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<AttendanceBulkResult?>, AttendanceBulkResult?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<AttendanceBulkResult?>,
                AttendanceBulkResult?
              >,
              AsyncValue<AttendanceBulkResult?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
