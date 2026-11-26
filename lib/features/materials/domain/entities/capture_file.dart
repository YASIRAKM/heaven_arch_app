import 'dart:typed_data';

/// A file to send with a capture or bill, held as bytes so it works on web.
final class CaptureFile {
  const CaptureFile({
    required this.fileName,
    required this.bytes,
    this.contentType,
  });

  final String fileName;
  final Uint8List bytes;

  /// MIME type such as `image/jpeg`; the API checks it against the bytes.
  final String? contentType;
}
