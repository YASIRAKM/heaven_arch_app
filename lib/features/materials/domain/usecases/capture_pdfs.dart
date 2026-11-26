import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_upload.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/capture_repository.dart';

/// Uploads bill PDFs as a new capture draft.
final class CapturePdfs implements UseCase<Capture, CaptureUpload> {
  const CapturePdfs(this.repository);

  final CaptureRepository repository;

  @override
  FutureEither<Capture> call(CaptureUpload params) =>
      repository.uploadPdfs(params);
}
