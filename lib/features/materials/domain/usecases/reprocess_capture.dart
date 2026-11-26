import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/capture_repository.dart';

/// Re-runs OCR or transcript parsing on the stored originals.
final class ReprocessCapture implements UseCase<Capture, String> {
  const ReprocessCapture(this.repository);

  final CaptureRepository repository;

  @override
  FutureEither<Capture> call(String params) => repository.reprocess(params);
}
