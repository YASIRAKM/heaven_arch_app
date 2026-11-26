import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

/// A binary file received from the API (a PDF, an export), held as bytes so
/// it works on every platform, including web.
@immutable
final class DownloadedFile {
  const DownloadedFile({
    required this.fileName,
    required this.bytes,
    required this.mimeType,
  });

  /// From the response's `Content-Disposition`, or the caller's fallback.
  final String fileName;
  final Uint8List bytes;

  /// From the response's `Content-Type`, such as `application/pdf`.
  final String mimeType;
}
