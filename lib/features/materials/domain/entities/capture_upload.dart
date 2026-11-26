import 'package:heavens_architecture/features/materials/domain/entities/capture_file.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_target.dart';

/// `CaptureFilesForm`: images or PDFs of one bill, with optional context.
final class CaptureUpload {
  const CaptureUpload({
    required this.files,
    this.target = CaptureTarget.materialBill,
    this.projectId,
    this.vendorId,
  });

  final List<CaptureFile> files;
  final CaptureTarget target;
  final String? projectId;
  final String? vendorId;
}
