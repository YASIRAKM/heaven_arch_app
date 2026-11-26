import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/files/domain/entities/file_info.dart';

/// Reads stored file metadata (`GET /files/{fileId}/info`, any member).
// ignore: one_member_abstracts, kept apart from transfers (Interface Segregation).
abstract interface class FileInfoReader {
  FutureEither<FileInfo> getFileInfo(String fileId);
}

/// Moves file content to the user: saved on the device, or opened outside
/// the app through a fresh signed link.
abstract interface class FileTransfer {
  /// Downloads `GET /files/{fileId}` as the signed-in member and saves it.
  /// `Right(null)` means the user cancelled the save dialog.
  FutureEither<Uri?> saveFile(String fileId);

  /// Fetches a fresh signed link (`GET /files/{fileId}/info`) and opens it
  /// in the browser or the app that handles the file type.
  FutureEither<void> openFile(String fileId);

  /// Downloads a public share (`GET /shared/{token}`, anonymous) and saves
  /// it. `Right(null)` means the user cancelled the save dialog.
  FutureEither<Uri?> saveSharedFile(String token);
}

/// The files feature's full repository.
abstract interface class FilesRepository
    implements FileInfoReader, FileTransfer {}
