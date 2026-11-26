import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_upload.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/capture_repository.dart';

/// Uploads bill photos as a new capture draft.
final class CaptureImages implements UseCase<Capture, CaptureUpload> {
  const CaptureImages(this.repository);

  final CaptureRepository repository;

  @override
  FutureEither<Capture> call(CaptureUpload params) =>
      repository.uploadImages(params);
}
