import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/files/file_saver.dart';
import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';

/// Fetches a binary API endpoint as the signed-in user and saves the result.
/// For PDFs such as `GET /quotations/{id}/pdf`, `GET /payroll/runs/{id}/pdf`
/// and `GET /settlements/{id}/pdf`.
// ignore: one_member_abstracts, a seam so features can fake downloads.
abstract interface class FileDownloader {
  /// Downloads [path] (relative to the API base URL) and saves it. The
  /// server's file name is used when it sends one, else [fallbackFileName].
  ///
  /// `Right(null)` means the user cancelled the save dialog.
  FutureEither<Uri?> downloadAndSave(
    String path, {
    required String fallbackFileName,
    Map<String, dynamic>? queryParameters,
  });
}

/// [FileDownloader] over [ApiClient.getBytes] (so the auth interceptor adds
/// the bearer token and refreshes it) and a [FileSaver].
final class ApiFileDownloader implements FileDownloader {
  const ApiFileDownloader({required ApiClient api, required FileSaver saver})
    : _api = api,
      _saver = saver;

  final ApiClient _api;
  final FileSaver _saver;

  @override
  FutureEither<Uri?> downloadAndSave(
    String path, {
    required String fallbackFileName,
    Map<String, dynamic>? queryParameters,
  }) => guard(() async {
    final file = await _api.getBytes(
      path,
      fallbackFileName: fallbackFileName,
      queryParameters: queryParameters,
    );
    return _saver.save(file);
  });
}
