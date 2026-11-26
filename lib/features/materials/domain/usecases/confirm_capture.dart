import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/domain/entities/confirm_capture_input.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/capture_repository.dart';

final class ConfirmCaptureParams {
  const ConfirmCaptureParams({required this.captureId, required this.input});

  final String captureId;
  final ConfirmCaptureInput input;
}

/// Creates and posts the bill from a reviewed capture (Owner, Administrator). Not marked idempotent: never auto-retried.
final class ConfirmCapture implements UseCase<Capture, ConfirmCaptureParams> {
  const ConfirmCapture(this.repository);

  final CaptureRepository repository;

  @override
  FutureEither<Capture> call(ConfirmCaptureParams params) =>
      repository.confirm(params.captureId, params.input);
}
