import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/auth/auth_tokens.dart';
import 'package:heavens_architecture/core/auth/persistent_token_store.dart';
import 'package:heavens_architecture/core/auth/session_expiry.dart';
import 'package:heavens_architecture/core/auth/token_refresh_coordinator.dart';
import 'package:heavens_architecture/core/auth/token_refresher.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/network/interceptors/auth_interceptor.dart';

import '../../../helpers/auth_fakes.dart';
import '../../../helpers/mocks.dart';

/// Answers 200 for a bearer in [validTokens], 401 otherwise, and records
/// what each request carried.
final class _FakeServer implements HttpClientAdapter {
  final Set<String> validTokens = {};
  final List<String?> seenAuth = [];
  final List<String> seenPaths = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (requestStream != null) await requestStream.drain<void>();
    final auth = options.headers['Authorization'] as String?;
    seenAuth.add(auth);
    seenPaths.add(options.path);
    final token = auth?.replaceFirst('Bearer ', '');
    final ok = token != null && validTokens.contains(token);
    return ResponseBody.fromString(
      jsonEncode(
        ok
            ? {'data': 'ok', 'meta': <String, Object?>{}}
            : {
                'error': {'code': 'UNAUTHENTICATED', 'message': 'Nope'},
              },
      ),
      ok ? 200 : 401,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

final class _GatedRefresher implements TokenRefresher {
  _GatedRefresher(this.server);

  final _FakeServer server;
  int calls = 0;
  Completer<void> gate = Completer()..complete();
  AppException? error;

  /// Whether the server accepts the tokens this refresher issues.
  bool serverAccepts = true;
  AuthTokens result = const AuthTokens(accessToken: 'a2', refreshToken: 'r2');

  @override
  Future<AuthTokens> refresh(String refreshToken) async {
    calls++;
    await gate.future;
    final failure = error;
    if (failure != null) throw failure;
    final access = result.accessToken;
    if (access != null && serverAccepts) server.validTokens.add(access);
    return result;
  }
}

void main() {
  late _FakeServer server;
  late PersistentTokenStore store;
  late _GatedRefresher refresher;
  late SessionExpiry expiry;
  late Dio dio;

  setUp(() async {
    server = _FakeServer();
    store = PersistentTokenStore(
      InMemoryKeyValueStorage(),
      persistAccessToken: true,
    );
    await store.save(const AuthTokens(accessToken: 'a1', refreshToken: 'r1'));
    refresher = _GatedRefresher(server);
    expiry = SessionExpiry();
    dio = Dio(BaseOptions(baseUrl: 'http://api.test/api/v1/'))
      ..httpClientAdapter = server;
    dio.interceptors.add(
      AuthInterceptor(
        store: store,
        coordinator: TokenRefreshCoordinator(
          store: store,
          refresher: refresher,
          expiry: expiry,
          logger: MockAppLogger(),
        ),
        retry: dio.fetch,
      ),
    );
  });

  tearDown(() => expiry.dispose());

  test('adds the bearer token to protected requests', () async {
    server.validTokens.add('a1');

    final response = await dio.get<Object?>('projects');

    expect(response.statusCode, 200);
    expect(server.seenAuth, ['Bearer a1']);
    expect(refresher.calls, 0);
  });

  test('sends anonymous auth endpoints without a token or refresh', () async {
    await expectLater(
      dio.post<Object?>('auth/login', data: {'email': 'x'}),
      throwsA(isA<DioException>()),
    );

    expect(server.seenAuth, [null]);
    expect(refresher.calls, 0);
  });

  test('refreshes once on 401 and retries with the new token', () async {
    final response = await dio.get<Object?>('projects');

    expect(response.statusCode, 200);
    expect(server.seenAuth, ['Bearer a1', 'Bearer a2']);
    expect(refresher.calls, 1);
    expect((await store.read())?.refreshToken, 'r2');
  });

  test('three parallel 401s make one refresh', () async {
    refresher.gate = Completer();

    final requests = [
      dio.get<Object?>('projects'),
      dio.get<Object?>('clients'),
      dio.get<Object?>('vendors'),
    ];
    while (server.seenAuth.length < 3 || refresher.calls < 1) {
      await pumpEventQueue();
    }
    refresher.gate.complete();
    final responses = await Future.wait(requests);

    expect(responses.map((r) => r.statusCode), [200, 200, 200]);
    expect(refresher.calls, 1);
    expect(server.seenAuth.where((a) => a == 'Bearer a2'), hasLength(3));
  });

  test('retries with an already rotated token without refreshing', () async {
    server.validTokens.add('a2');
    final request = dio.get<Object?>('projects');
    // Another request rotated the pair while this one was in flight.
    await store.save(const AuthTokens(accessToken: 'a2', refreshToken: 'r2'));

    final response = await request;

    expect(response.statusCode, 200);
    expect(refresher.calls, 0);
  });

  test('a rejected refresh propagates the original 401', () async {
    refresher.error = const ServerException(
      'Refresh token has expired.',
      statusCode: 401,
    );

    final error = await dio
        .get<Object?>('projects')
        .then<DioException?>(
          (_) => null,
          onError: (Object e) => e as DioException,
        );

    expect(error?.response?.statusCode, 401);
    expect(refresher.calls, 1);
    expect(await store.read(), isNull);
  });

  test('a second 401 after the retry propagates with no loop', () async {
    // The refresh succeeds but the server still rejects the new token.
    refresher.serverAccepts = false;
    final error = await dio
        .get<Object?>('projects')
        .then<DioException?>(
          (_) => null,
          onError: (Object e) => e as DioException,
        );

    expect(error?.response?.statusCode, 401);
    expect(refresher.calls, 1);
    expect(server.seenAuth, hasLength(2));
  });

  test('never refreshes for auth/refresh itself', () async {
    await expectLater(
      dio.post<Object?>('auth/refresh', data: {'refreshToken': 'r1'}),
      throwsA(isA<DioException>()),
    );
    expect(refresher.calls, 0);
  });

  test('refreshes before sending when only the refresh token exists', () async {
    await store.save(const AuthTokens(accessToken: null, refreshToken: 'r1'));

    final response = await dio.get<Object?>('projects');

    expect(response.statusCode, 200);
    expect(server.seenAuth, ['Bearer a2']);
    expect(refresher.calls, 1);
  });

  test('retries a multipart upload with a fresh form', () async {
    final form = FormData.fromMap({'note': 'site photo'});

    final response = await dio.post<Object?>('captures', data: form);

    expect(response.statusCode, 200);
    expect(server.seenAuth, ['Bearer a1', 'Bearer a2']);
  });
}
