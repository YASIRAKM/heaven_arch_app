import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/network_error_kind.dart';
import 'package:heavens_architecture/core/files/downloaded_file.dart';
import 'package:heavens_architecture/core/files/mime_types.dart';
import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_error_parser.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/network/content_disposition.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';

/// [ApiClient] implementation backed by [Dio].
final class DioApiClient implements ApiClient {
  const DioApiClient(this._dio);

  final Dio _dio;

  @override
  Future<T?> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? options,
  }) => _send(
    () => _dio.get<T>(
      path,
      queryParameters: queryParameters,
      options: _options(options),
    ),
  );

  @override
  Future<T?> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? options,
  }) => _send(
    () => _dio.post<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: _options(options),
    ),
  );

  @override
  Future<T?> put<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? options,
  }) => _send(
    () => _dio.put<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: _options(options),
    ),
  );

  @override
  Future<T?> patch<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? options,
  }) => _send(
    () => _dio.patch<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: _options(options),
    ),
  );

  @override
  Future<T?> delete<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? options,
  }) => _send(
    () => _dio.delete<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: _options(options),
    ),
  );

  @override
  Future<T?> postMultipart<T>(
    String path, {
    required MultipartBody body,
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? options,
    UploadProgressCallback? onSendProgress,
  }) => _send(
    () => _dio.post<T>(
      path,
      data: _formData(body),
      queryParameters: queryParameters,
      options: _options(options),
      onSendProgress: onSendProgress,
    ),
  );

  @override
  Future<DownloadedFile> getBytes(
    String path, {
    required String fallbackFileName,
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? options,
  }) async {
    final Response<List<int>> response;
    try {
      response = await _dio.get<List<int>>(
        path,
        queryParameters: queryParameters,
        options: Options(
          responseType: ResponseType.bytes,
          headers: options?.resolvedHeaders,
        ),
      );
    } on DioException catch (e) {
      throw _toAppException(_withDecodedBody(e));
    }
    final headers = response.headers;
    return DownloadedFile(
      fileName:
          ContentDisposition.fileName(headers.value('content-disposition')) ??
          fallbackFileName,
      bytes: Uint8List.fromList(response.data ?? const []),
      mimeType:
          headers.value(Headers.contentTypeHeader)?.split(';').first.trim() ??
          MimeTypes.fromFileName(fallbackFileName) ??
          MimeTypes.octetStream,
    );
  }

  // A bytes request gets its error envelope as bytes too; decode it so
  // `parseServerError` reads the code and message as for JSON requests.
  DioException _withDecodedBody(DioException e) {
    final response = e.response;
    final data = response?.data;
    if (response == null || data is! List<int>) return e;
    Object? body;
    try {
      body = jsonDecode(utf8.decode(data));
    } on FormatException {
      body = null;
    }
    return e.copyWith(
      response: Response<Object?>(
        requestOptions: response.requestOptions,
        data: body,
        statusCode: response.statusCode,
        statusMessage: response.statusMessage,
        headers: response.headers,
      ),
    );
  }

  Options? _options(ApiRequestOptions? options) {
    if (options == null) return null;
    final headers = options.resolvedHeaders;
    return headers.isEmpty ? null : Options(headers: headers);
  }

  FormData _formData(MultipartBody body) {
    final form = FormData();
    form.fields.addAll(body.fields.entries);
    for (final file in body.files) {
      form.files.add(
        MapEntry(
          file.fieldName,
          MultipartFile.fromBytes(
            file.bytes,
            filename: file.fileName,
            contentType: file.contentType == null
                ? null
                : DioMediaType.parse(file.contentType!),
          ),
        ),
      );
    }
    return form;
  }

  Future<T?> _send<T>(Future<Response<T>> Function() request) async {
    try {
      final response = await request();
      return response.data;
    } on DioException catch (e) {
      throw _toAppException(e);
    }
  }

  // Dio's own `message` is developer text ("The connection errored:
  // XMLHttpRequest onError ..."). It is kept as the diagnostic message (the
  // LoggingInterceptor logs the full DioException), and the UI picks its text
  // from the kind in `failureMessage`.
  AppException _toAppException(DioException e) => switch (e.type) {
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout ||
    DioExceptionType.transformTimeout => _network(
      e,
      NetworkErrorKind.timeout,
    ),
    DioExceptionType.connectionError => _network(
      e,
      NetworkErrorKind.noConnection,
    ),
    DioExceptionType.badCertificate => _network(
      e,
      NetworkErrorKind.badCertificate,
    ),
    DioExceptionType.cancel => _network(e, NetworkErrorKind.cancelled),
    DioExceptionType.badResponse => parseServerError(
      statusCode: e.response?.statusCode,
      body: e.response?.data,
      statusMessage: e.response?.statusMessage,
    ),
    // No response and no known cause: neutral text, never Dio's message.
    DioExceptionType.unknown => ServerException(
      'Something went wrong. Please try again.',
      statusCode: e.response?.statusCode,
    ),
  };

  NetworkException _network(DioException e, NetworkErrorKind kind) =>
      NetworkException(e.message ?? kind.name, kind: kind);
}
