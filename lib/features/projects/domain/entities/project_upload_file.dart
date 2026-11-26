import 'dart:typed_data';

/// A plan file to upload, held as bytes so it works on web (no file paths).
final class ProjectUploadFile {
  const ProjectUploadFile({
    required this.fileName,
    required this.bytes,
    this.contentType,
  });

  final String fileName;
  final Uint8List bytes;

  /// MIME type such as `image/jpeg` or `application/pdf`. The API checks it
  /// against the file's extension and signature.
  final String? contentType;
}
