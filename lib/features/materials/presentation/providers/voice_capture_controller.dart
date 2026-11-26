import 'package:heavens_architecture/core/sync/data_revision.dart';
import 'package:heavens_architecture/features/materials/di/materials_providers.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_target.dart';
import 'package:heavens_architecture/features/materials/domain/entities/voice_capture_input.dart';
import 'package:heavens_architecture/shared/state/mutation_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'voice_capture_controller.g.dart';

/// Creates a material bill capture from a typed or dictated transcript.
/// Audio recording needs a plugin this app does not have yet.
@riverpod
class VoiceCaptureController extends _$VoiceCaptureController {
  @override
  MutationState<Capture> build() => const MutationState.idle();

  Future<void> submit({
    required String transcript,
    String? projectId,
    String? vendorId,
  }) async {
    if (state.isRunning) return;
    state = state.running();
    final result = await ref
        .read(captureVoiceProvider)
        .call(
          VoiceCaptureInput(
            target: CaptureTarget.materialBill,
            transcript: transcript,
            projectId: projectId,
            vendorId: vendorId,
          ),
        );
    if (!ref.mounted) return;
    state = result.fold(
      (failure) => MutationState(failure: failure),
      (capture) => MutationState(result: capture),
    );
    if (result.isRight()) {
      ref.read(dataRevisionProvider(DataTopic.materialBills).notifier).bump();
    }
  }

  void reset() => state = const MutationState.idle();
}
