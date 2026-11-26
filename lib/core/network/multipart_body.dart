import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

/// A file to upload, held as bytes so it works on web (no file paths).
@immutable
final class UploadFile {
  const UploadFile({
    required this.fileName,
    required this.bytes,
    this.contentType,
    this.fieldName = defaultFieldName,
  });

  /// The API binds uploads from a repeating `files` field.
  static const defaultFieldName = 'files';

  final String fileName;
  final Uint8List bytes;

  /// MIME type such as `image/jpeg` or `application/pdf`. The API checks it
  /// against the file's signature, so pass the real type when known.
  final String? contentType;

  final String fieldName;
}

/// A `multipart/form-data` request body: text fields plus files.
@immutable
final class MultipartBody {
  const MultipartBody({this.fields = const {}, this.files = const []});

  final Map<String, String> fields;
  final List<UploadFile> files;
}
