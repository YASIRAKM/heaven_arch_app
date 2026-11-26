// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_quick_entry_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The quick-entry input for the day [date]. Keyed by date, so changing the
/// date starts a fresh form. Saving goes through
/// [RecordAttendanceBulkController] for the same date.

@ProviderFor(AttendanceQuickEntryController)
final attendanceQuickEntryControllerProvider =
    AttendanceQuickEntryControllerFamily._();

/// The quick-entry input for the day [date]. Keyed by date, so changing the
/// date starts a fresh form. Saving goes through
/// [RecordAttendanceBulkController] for the same date.
final class AttendanceQuickEntryControllerProvider
    extends
        $NotifierProvider<
          AttendanceQuickEntryController,
          AttendanceQuickEntryState
        > {
  /// The quick-entry input for the day [date]. Keyed by date, so changing the
  /// date starts a fresh form. Saving goes through
  /// [RecordAttendanceBulkController] for the same date.
  AttendanceQuickEntryControllerProvider._({
    required AttendanceQuickEntryControllerFamily super.from,
    required DateTime super.argument,
  }) : super(
         retry: null,
         name: r'attendanceQuickEntryControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$attendanceQuickEntryControllerHash();

  @override
  String toString() {
    return r'attendanceQuickEntryControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  AttendanceQuickEntryController create() => AttendanceQuickEntryController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AttendanceQuickEntryState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AttendanceQuickEntryState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is AttendanceQuickEntryControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$attendanceQuickEntryControllerHash() =>
    r'6a82283bc43b0debbb2e9d320fdc5c1c359449f6';

/// The quick-entry input for the day [date]. Keyed by date, so changing the
/// date starts a fresh form. Saving goes through
/// [RecordAttendanceBulkController] for the same date.

final class AttendanceQuickEntryControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          AttendanceQuickEntryController,
          AttendanceQuickEntryState,
          AttendanceQuickEntryState,
          AttendanceQuickEntryState,
          DateTime
        > {
  AttendanceQuickEntryControllerFamily._()
    : super(
        retry: null,
        name: r'attendanceQuickEntryControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The quick-entry input for the day [date]. Keyed by date, so changing the
  /// date starts a fresh form. Saving goes through
  /// [RecordAttendanceBulkController] for the same date.

  AttendanceQuickEntryControllerProvider call(DateTime date) =>
      AttendanceQuickEntryControllerProvider._(argument: date, from: this);

  @override
  String toString() => r'attendanceQuickEntryControllerProvider';
}

/// The quick-entry input for the day [date]. Keyed by date, so changing the
/// date starts a fresh form. Saving goes through
/// [RecordAttendanceBulkController] for the same date.

abstract class _$AttendanceQuickEntryController
    extends $Notifier<AttendanceQuickEntryState> {
  late final _$args = ref.$arg as DateTime;
  DateTime get date => _$args;

  AttendanceQuickEntryState build(DateTime date);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AttendanceQuickEntryState, AttendanceQuickEntryState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AttendanceQuickEntryState, AttendanceQuickEntryState>,
              AttendanceQuickEntryState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
