// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_attendance_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Records or edits attendance. `null` data is idle; data is the outcome
/// the server confirmed; an error holds the `Failure` for the form.

@ProviderFor(SaveAttendanceController)
final saveAttendanceControllerProvider = SaveAttendanceControllerProvider._();

/// Records or edits attendance. `null` data is idle; data is the outcome
/// the server confirmed; an error holds the `Failure` for the form.
final class SaveAttendanceControllerProvider
    extends
        $AsyncNotifierProvider<
          SaveAttendanceController,
          AttendanceSaveOutcome?
        > {
  /// Records or edits attendance. `null` data is idle; data is the outcome
  /// the server confirmed; an error holds the `Failure` for the form.
  SaveAttendanceControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saveAttendanceControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saveAttendanceControllerHash();

  @$internal
  @override
  SaveAttendanceController create() => SaveAttendanceController();
}

String _$saveAttendanceControllerHash() =>
    r'517a5e9eaefca6c6fe2e9fb9d821d0e215ad286c';

/// Records or edits attendance. `null` data is idle; data is the outcome
/// the server confirmed; an error holds the `Failure` for the form.

abstract class _$SaveAttendanceController
    extends $AsyncNotifier<AttendanceSaveOutcome?> {
  FutureOr<AttendanceSaveOutcome?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<AttendanceSaveOutcome?>, AttendanceSaveOutcome?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<AttendanceSaveOutcome?>,
                AttendanceSaveOutcome?
              >,
              AsyncValue<AttendanceSaveOutcome?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
