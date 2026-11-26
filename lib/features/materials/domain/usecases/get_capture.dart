import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/capture_repository.dart';

/// Loads one capture with its drafts and attachments.
final class GetCapture implements UseCase<Capture, String> {
  const GetCapture(this.repository);

  final CaptureRepository repository;

  @override
  FutureEither<Capture> call(String params) => repository.getCapture(params);
}
