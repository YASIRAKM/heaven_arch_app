// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_capture_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Creates a material bill capture from a typed or dictated transcript.
/// Audio recording needs a plugin this app does not have yet.

@ProviderFor(VoiceCaptureController)
final voiceCaptureControllerProvider = VoiceCaptureControllerProvider._();

/// Creates a material bill capture from a typed or dictated transcript.
/// Audio recording needs a plugin this app does not have yet.
final class VoiceCaptureControllerProvider
    extends $NotifierProvider<VoiceCaptureController, MutationState<Capture>> {
  /// Creates a material bill capture from a typed or dictated transcript.
  /// Audio recording needs a plugin this app does not have yet.
  VoiceCaptureControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'voiceCaptureControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$voiceCaptureControllerHash();

  @$internal
  @override
  VoiceCaptureController create() => VoiceCaptureController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MutationState<Capture> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MutationState<Capture>>(value),
    );
  }
}

String _$voiceCaptureControllerHash() =>
    r'0babb2e9a14b257385800510fc7ed98cd7b0ad80';

/// Creates a material bill capture from a typed or dictated transcript.
/// Audio recording needs a plugin this app does not have yet.

abstract class _$VoiceCaptureController
    extends $Notifier<MutationState<Capture>> {
  MutationState<Capture> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<MutationState<Capture>, MutationState<Capture>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<MutationState<Capture>, MutationState<Capture>>,
              MutationState<Capture>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
