import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/files/mime_types.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';

/// Which files a picker offers.
enum PickableFileKind {
  /// Any file.
  any(null),

  /// Photos and other images.
  image(['jpg', 'jpeg', 'png', 'webp', 'heic']),

  /// PDF documents.
  pdf(['pdf']),

  /// Images or PDFs, as bill sources and attachments accept.
  imageOrPdf(['jpg', 'jpeg', 'png', 'webp', 'heic', 'pdf']),

  /// Recorded audio files accepted by `/captures/voice`.
  audio(['m4a', 'mp3', 'wav', 'webm', 'ogg'])
  ;

  const PickableFileKind(this.extensions);

  /// Allowed extensions, or null for any file.
  final List<String>? extensions;
}

/// Lets the user choose files from the device and returns them as bytes, so
/// uploads work the same on web, mobile and desktop (F7, [UploadFile]).
// ignore: one_member_abstracts, a seam so tests never open a dialog.
abstract interface class FilePickerService {
  /// Opens the platform picker. Returns an empty list when the user cancels.
  ///
  /// Each file carries its name, bytes and MIME type (from the platform, or
  /// from the extension), with [fieldName] as its multipart field.
  /// Throws `FileAccessException` when the platform picker fails.
  Future<List<UploadFile>> pickFiles({
    PickableFileKind kind = PickableFileKind.any,
    bool allowMultiple = false,
    String fieldName = UploadFile.defaultFieldName,
  });
}

/// A file the platform picker returned: its name, its MIME type when the
/// platform knows it, and a way to read its bytes.
typedef PickedPlatformFile = ({
  String name,
  String? mimeType,
  Future<Uint8List> Function() readBytes,
});

/// The plugin's pick call, injectable so tests never open a real dialog.
/// [extensions] null means any file.
typedef PickPlatformFiles =
    Future<List<PickedPlatformFile>> Function({List<String>? extensions});

Future<List<PickedPlatformFile>> _pluginPickFiles({
  List<String>? extensions,
}) async {
  final files = await FilePicker.pickFiles(
    type: extensions == null ? FileType.any : FileType.custom,
    allowedExtensions: extensions,
  );
  return [
    for (final file in files)
      (
        name: file.name,
        mimeType: file.xFile.mimeType,
        readBytes: file.readAsBytes,
      ),
  ];
}

/// [FilePickerService] over the `file_picker` plugin (all six platforms).
final class PlatformFilePickerService implements FilePickerService {
  const PlatformFilePickerService({PickPlatformFiles pick = _pluginPickFiles})
    : _pick = pick;

  final PickPlatformFiles _pick;

  @override
  Future<List<UploadFile>> pickFiles({
    PickableFileKind kind = PickableFileKind.any,
    bool allowMultiple = false,
    String fieldName = UploadFile.defaultFieldName,
  }) async {
    final List<PickedPlatformFile> picked;
    try {
      picked = await _pick(extensions: kind.extensions);
    } on Object catch (e) {
      // Boundary: plugin errors become the one exception the contract allows.
      throw FileAccessException('File picker failed: $e');
    }
    // file_picker 13 always allows several files; keep the first when the
    // caller wants one.
    final chosen = allowMultiple ? picked : picked.take(1);
    try {
      return [
        for (final file in chosen)
          UploadFile(
            fileName: file.name,
            bytes: await file.readBytes(),
            contentType: _mimeType(file),
            fieldName: fieldName,
          ),
      ];
    } on Object catch (e) {
      throw FileAccessException('Could not read the picked file: $e');
    }
  }

  // The API checks the declared type against the file's signature, so the
  // platform's type wins and the extension is the fallback.
  String? _mimeType(PickedPlatformFile file) {
    final fromPlatform = file.mimeType;
    if (fromPlatform != null && fromPlatform.isNotEmpty) return fromPlatform;
    return MimeTypes.fromFileName(file.name);
  }
}
