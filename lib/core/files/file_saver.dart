import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/files/downloaded_file.dart';

/// Saves a file the app holds in memory (a PDF certificate, an export) where
/// the user chooses: a save dialog on desktop and mobile, a browser download
/// on web.
// ignore: one_member_abstracts, a seam so tests never open a dialog.
abstract interface class FileSaver {
  /// Returns where the file went, or null when the user cancelled.
  /// Throws `FileAccessException` when the platform could not save it.
  Future<Uri?> save(DownloadedFile file);
}

/// The plugin's save call, injectable so tests never open a real dialog.
typedef SavePlatformFile =
    Future<Uri?> Function({
      required String fileName,
      required Uint8List bytes,
      required String mimeType,
    });

Future<Uri?> _pluginSaveFile({
  required String fileName,
  required Uint8List bytes,
  required String mimeType,
}) => FilePicker.saveFile(fileName: fileName, bytes: bytes, mimeType: mimeType);

/// [FileSaver] over `file_picker`'s `saveFile` (all six platforms; on web
/// the browser downloads the file).
final class PlatformFileSaver implements FileSaver {
  const PlatformFileSaver({SavePlatformFile save = _pluginSaveFile})
    : _save = save;

  final SavePlatformFile _save;

  @override
  Future<Uri?> save(DownloadedFile file) async {
    try {
      return await _save(
        fileName: file.fileName,
        bytes: file.bytes,
        mimeType: file.mimeType,
      );
    } on Object catch (e) {
      // Boundary: plugin errors become the one exception the contract allows.
      throw FileAccessException('Could not save "${file.fileName}": $e');
    }
  }
}
