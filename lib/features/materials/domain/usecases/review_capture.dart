import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_draft.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_target.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/capture_repository.dart';

final class ReviewCaptureParams {
  const ReviewCaptureParams({
    required this.captureId,
    required this.fields,
    this.target,
  });

  final String captureId;
  final CaptureDraft fields;
  final CaptureTarget? target;
}

/// Saves the reviewed draft; the original extraction is kept by the server.
final class ReviewCapture implements UseCase<Capture, ReviewCaptureParams> {
  const ReviewCapture(this.repository);

  final CaptureRepository repository;

  @override
  FutureEither<Capture> call(ReviewCaptureParams params) =>
      repository.review(params.captureId, params.fields, target: params.target);
}
