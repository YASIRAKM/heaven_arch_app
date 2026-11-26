import 'package:heavens_architecture/features/materials/domain/entities/capture_file.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_target.dart';

/// `VoiceCaptureForm`. The API needs an audio file or a transcript.
final class VoiceCaptureInput {
  const VoiceCaptureInput({
    required this.target,
    this.transcript,
    this.audio,
    this.projectId,
    this.vendorId,
  });

  final CaptureTarget target;
  final String? transcript;
  final CaptureFile? audio;
  final String? projectId;
  final String? vendorId;
}
