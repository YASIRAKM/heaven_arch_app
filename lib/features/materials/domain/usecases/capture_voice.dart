import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/domain/entities/voice_capture_input.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/capture_repository.dart';

/// Creates a capture draft from a voice note or its transcript.
final class CaptureVoice implements UseCase<Capture, VoiceCaptureInput> {
  const CaptureVoice(this.repository);

  final CaptureRepository repository;

  @override
  FutureEither<Capture> call(VoiceCaptureInput params) =>
      repository.createVoice(params);
}
