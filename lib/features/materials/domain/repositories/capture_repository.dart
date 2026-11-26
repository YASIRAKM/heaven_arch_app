import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_draft.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_query.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_target.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_upload.dart';
import 'package:heavens_architecture/features/materials/domain/entities/confirm_capture_input.dart';
import 'package:heavens_architecture/features/materials/domain/entities/voice_capture_input.dart';

/// `/captures`: uploads create review drafts; nothing financial happens
/// until a reviewed capture is confirmed.
abstract interface class CaptureRepository {
  FutureEither<Paged<Capture>> getCaptures(CaptureQuery query);

  FutureEither<Capture> getCapture(String captureId);

  FutureEither<Capture> uploadImages(CaptureUpload upload);

  FutureEither<Capture> uploadPdfs(CaptureUpload upload);

  FutureEither<Capture> createVoice(VoiceCaptureInput input);

  FutureEither<Capture> review(
    String captureId,
    CaptureDraft fields, {
    CaptureTarget? target,
  });

  FutureEither<Capture> confirm(String captureId, ConfirmCaptureInput input);

  FutureEither<Capture> reject(String captureId, {required String reason});

  FutureEither<Capture> reprocess(String captureId);
}
