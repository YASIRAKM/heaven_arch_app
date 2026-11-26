import 'package:dio/dio.dart';
import 'package:heavens_architecture/core/auth/anonymous_endpoints.dart';
import 'package:heavens_architecture/core/auth/token_refresh_coordinator.dart';
import 'package:heavens_architecture/core/auth/token_store.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';

/// Sends a request again (normally `Dio.fetch` of the same Dio).
typedef RequestRetrier = Future<Response<dynamic>> Function(RequestOptions);

/// Adds `Authorization: Bearer` to every protected request and recovers from
/// an expired access token with one single-flight refresh.
///
/// * Anonymous `/auth` endpoints get no header and never trigger a refresh,
///   so a wrong password stays a plain 401.
/// * On 401 it first checks whether another request already rotated the
///   token, and retries with the current one without refreshing.
/// * Each request is retried at most once, so a second 401 propagates and
///   there is no refresh loop.
final class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required TokenStore store,
    required TokenRefreshCoordinator coordinator,
    required RequestRetrier retry,
  }) : _store = store,
       _coordinator = coordinator,
       _retry = retry;

  final TokenStore _store;
  final TokenRefreshCoordinator _coordinator;
  final RequestRetrier _retry;

  static const _sentTokenKey = 'auth.sentToken';
  static const _retriedKey = 'auth.retried';

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (AnonymousEndpoints.matches(options.path)) return handler.next(options);
    final token = await _currentAccessToken(refreshIfMissing: true);
    _authorize(options, token);
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    if (err.response?.statusCode != 401 ||
        AnonymousEndpoints.matches(options.path) ||
        options.extra[_retriedKey] == true) {
      return handler.next(err);
    }

    final sent = options.extra[_sentTokenKey] as String?;
    var token = await _currentAccessToken(refreshIfMissing: false);
    if (token == null || token == sent) {
      final outcome = await _coordinator.refresh();
      if (outcome is! RefreshSucceeded) return handler.next(err);
      token = outcome.accessToken;
    }

    try {
      handler.resolve(await _retry(_retryOptions(options, token)));
    } on DioException catch (retryError) {
      handler.next(retryError);
    }
  }

  Future<String?> _currentAccessToken({required bool refreshIfMissing}) async {
    try {
      final tokens = await _store.read();
      if (tokens == null) return null;
      final access = tokens.accessToken;
      if (access != null || !refreshIfMissing) return access;
      // Only the refresh token survived a reload or restart: refresh first
      // instead of spending a request on a certain 401.
      final outcome = await _coordinator.refresh();
      return outcome is RefreshSucceeded ? outcome.accessToken : null;
    } on CacheException {
      return null;
    }
  }

  void _authorize(RequestOptions options, String? token) {
    options.extra[_sentTokenKey] = token;
    if (token == null) {
      options.headers.remove('Authorization');
    } else {
      options.headers['Authorization'] = 'Bearer $token';
    }
  }

  RequestOptions _retryOptions(RequestOptions options, String token) {
    final data = options.data;
    final retry = options.copyWith(
      // A sent FormData is finalized and cannot be sent twice.
      data: data is FormData ? data.clone() : data,
      headers: {...options.headers},
      extra: {...options.extra, _retriedKey: true},
    );
    _authorize(retry, token);
    return retry;
  }
}
