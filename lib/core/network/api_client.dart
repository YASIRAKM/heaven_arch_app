import 'package:heavens_architecture/core/files/downloaded_file.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';

/// Reports upload progress in bytes; `total` is -1 when unknown.
typedef UploadProgressCallback = void Function(int sent, int total);

/// HTTP abstraction used by remote data sources.
///
/// Data sources depend on this interface, never on `Dio` directly, so the
/// HTTP library can be swapped or mocked (Dependency Inversion).
///
/// Paths are relative to the configured base URL (which ends in `/api/v1/`).
/// Implementations throw `ServerException` / `NetworkException` on failure.
abstract interface class ApiClient {
  Future<T?> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? options,
  });

  Future<T?> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? options,
  });

  Future<T?> put<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? options,
  });

  Future<T?> patch<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? options,
  });

  Future<T?> delete<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? options,
  });

  /// Sends [body] as `multipart/form-data` with `POST`, the only method the
  /// API uses for uploads.
  Future<T?> postMultipart<T>(
    String path, {
    required MultipartBody body,
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? options,
    UploadProgressCallback? onSendProgress,
  });

  /// Fetches a binary endpoint (a PDF) with `GET` and returns its bytes,
  /// `Content-Type` and file name (`Content-Disposition`, else
  /// [fallbackFileName]). An error response is parsed like any other.
  Future<DownloadedFile> getBytes(
    String path, {
    required String fallbackFileName,
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? options,
  });
}
