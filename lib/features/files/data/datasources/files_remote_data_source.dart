import 'package:heavens_architecture/core/files/downloaded_file.dart';
import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/features/files/data/models/file_info_model.dart';

/// Calls `/files` and `/shared`. Throws `ServerException` or
/// `NetworkException`.
abstract interface class FilesRemoteDataSource {
  /// `GET /files/{fileId}/info`.
  Future<FileInfoModel> getInfo(String fileId);

  /// `GET /files/{fileId}`. The auth interceptor adds the bearer token, which
  /// the controller accepts in place of a signed `token` query.
  Future<DownloadedFile> download(String fileId);

  /// `GET /shared/{token}` (anonymous).
  Future<DownloadedFile> downloadShared(String token);
}

final class FilesRemoteDataSourceImpl implements FilesRemoteDataSource {
  const FilesRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  static String _file(String fileId) => 'files/${Uri.encodeComponent(fileId)}';

  @override
  Future<FileInfoModel> getInfo(String fileId) async {
    final body = await _client.get<Object>('${_file(fileId)}/info');
    return unwrapObject(body, FileInfoModel.fromJson);
  }

  // The server sends the original name in `Content-Disposition`; the
  // fallback is only used when that header is missing.
  @override
  Future<DownloadedFile> download(String fileId) =>
      _client.getBytes(_file(fileId), fallbackFileName: 'file-$fileId');

  @override
  Future<DownloadedFile> downloadShared(String token) => _client.getBytes(
    'shared/${Uri.encodeComponent(token)}',
    fallbackFileName: 'shared-file',
  );
}
