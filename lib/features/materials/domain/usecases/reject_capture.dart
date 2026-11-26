import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/capture_repository.dart';

final class RejectCaptureParams {
  const RejectCaptureParams({required this.captureId, required this.reason});

  final String captureId;
  final String reason;
}

/// Rejects a capture that has not been confirmed.
final class RejectCapture implements UseCase<Capture, RejectCaptureParams> {
  const RejectCapture(this.repository);

  final CaptureRepository repository;

  @override
  FutureEither<Capture> call(RejectCaptureParams params) =>
      repository.reject(params.captureId, reason: params.reason);
}
