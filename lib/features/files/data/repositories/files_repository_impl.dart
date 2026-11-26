import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/files/external_link_launcher.dart';
import 'package:heavens_architecture/core/files/file_saver.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/files/data/datasources/api_link_resolver.dart';
import 'package:heavens_architecture/features/files/data/datasources/files_remote_data_source.dart';
import 'package:heavens_architecture/features/files/domain/entities/file_info.dart';
import 'package:heavens_architecture/features/files/domain/repositories/files_repository.dart';

/// Coordinates the API, the device's save dialog and the link launcher.
/// Every call is wrapped in `guard()`: API errors, `FileAccessException`s
/// from the device services and malformed links all become failures.
final class FilesRepositoryImpl implements FilesRepository {
  const FilesRepositoryImpl({
    required FilesRemoteDataSource remote,
    required FileSaver saver,
    required ExternalLinkLauncher launcher,
    required ApiLinkResolver links,
  }) : _remote = remote,
       _saver = saver,
       _launcher = launcher,
       _links = links;

  final FilesRemoteDataSource _remote;
  final FileSaver _saver;
  final ExternalLinkLauncher _launcher;
  final ApiLinkResolver _links;

  @override
  FutureEither<FileInfo> getFileInfo(String fileId) =>
      guard(() async => (await _remote.getInfo(fileId)).toEntity());

  @override
  FutureEither<Uri?> saveFile(String fileId) =>
      guard(() async => _saver.save(await _remote.download(fileId)));

  @override
  FutureEither<void> openFile(String fileId) => guard(() async {
    // Always a fresh link: signed links expire after 30 minutes.
    final info = await _remote.getInfo(fileId);
    await _launcher.open(_links.resolve(info.url));
  });

  @override
  FutureEither<Uri?> saveSharedFile(String token) =>
      guard(() async => _saver.save(await _remote.downloadShared(token)));
}
