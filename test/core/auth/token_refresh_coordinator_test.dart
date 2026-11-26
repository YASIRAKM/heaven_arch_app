import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/auth/auth_tokens.dart';
import 'package:heavens_architecture/core/auth/persistent_token_store.dart';
import 'package:heavens_architecture/core/auth/session_expiry.dart';
import 'package:heavens_architecture/core/auth/token_refresh_coordinator.dart';
import 'package:heavens_architecture/core/auth/token_refresher.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/auth_fakes.dart';
import '../../helpers/mocks.dart';

/// Refresher whose next answer the test controls.
final class _ScriptedRefresher implements TokenRefresher {
  int calls = 0;
  final List<String> sent = [];
  Completer<AuthTokens> next = Completer();

  @override
  Future<AuthTokens> refresh(String refreshToken) {
    calls++;
    sent.add(refreshToken);
    return next.future;
  }
}

void main() {
  late InMemoryKeyValueStorage storage;
  late PersistentTokenStore store;
  late _ScriptedRefresher refresher;
  late SessionExpiry expiry;
  late List<SessionEndReason> signals;
  late TokenRefreshCoordinator coordinator;

  const rotated = AuthTokens(accessToken: 'a2', refreshToken: 'r2');

  setUp(() async {
    storage = InMemoryKeyValueStorage();
    store = PersistentTokenStore(storage, persistAccessToken: true);
    await store.save(const AuthTokens(accessToken: 'a1', refreshToken: 'r1'));
    refresher = _ScriptedRefresher();
    expiry = SessionExpiry();
    signals = [];
    expiry.events.listen(signals.add);
    coordinator = TokenRefreshCoordinator(
      store: store,
      refresher: refresher,
      expiry: expiry,
      logger: MockAppLogger(),
    );
  });

  tearDown(() => expiry.dispose());

  test('parallel callers share one refresh', () async {
    final results = [
      coordinator.refresh(),
      coordinator.refresh(),
      coordinator.refresh(),
    ];
    refresher.next.complete(rotated);

    final outcomes = await Future.wait(results);

    expect(refresher.calls, 1);
    expect(refresher.sent, ['r1']);
    for (final outcome in outcomes) {
      expect((outcome as RefreshSucceeded).accessToken, 'a2');
    }
    expect((await store.read())?.refreshToken, 'r2');
  });

  test('a 401 clears tokens and signals an expired session', () async {
    final result = coordinator.refresh();
    refresher.next.completeError(
      const ServerException('Refresh token has expired.', statusCode: 401),
    );

    final outcome = await result;
    await pumpEventQueue();

    expect(outcome, isA<RefreshRejected>());
    expect(await store.read(), isNull);
    expect(signals, [SessionEndReason.sessionExpired]);
  });

  test('a revoked family gives the session revoked reason', () async {
    final result = coordinator.refresh();
    refresher.next.completeError(
      const ServerException(
        'Refresh token has been revoked.',
        statusCode: 401,
        code: 'UNAUTHENTICATED',
      ),
    );

    final outcome = await result as RefreshRejected;
    await pumpEventQueue();

    expect(outcome.reason, SessionEndReason.sessionRevoked);
    expect(signals, [SessionEndReason.sessionRevoked]);
  });

  test(
    'offline keeps the tokens and is not re-sent within the burst',
    () async {
      final first = coordinator.refresh();
      final second = coordinator.refresh();
      refresher.next.completeError(const NetworkException('offline'));

      expect(await first, isA<RefreshUnavailable>());
      expect(await second, isA<RefreshUnavailable>());
      expect(refresher.calls, 1);
      expect((await store.read())?.refreshToken, 'r1');
      expect(signals, isEmpty);
    },
  );

  test('a 429 keeps the tokens and never signs out', () async {
    final result = coordinator.refresh();
    refresher.next.completeError(
      const ServerException('Too many requests', statusCode: 429),
    );

    expect(await result, isA<RefreshUnavailable>());
    expect((await store.read())?.refreshToken, 'r1');
    expect(signals, isEmpty);
  });

  test('a later 401 starts a new refresh after the first finished', () async {
    final first = coordinator.refresh();
    refresher.next.completeError(const NetworkException('offline'));
    await first;

    refresher.next = Completer()..complete(rotated);
    final second = await coordinator.refresh();

    expect(second, isA<RefreshSucceeded>());
    expect(refresher.calls, 2);
  });

  test(
    'with no tokens it rejects without calling the server or signalling',
    () async {
      await store.clear();

      final outcome = await coordinator.refresh();
      await pumpEventQueue();

      expect(outcome, isA<RefreshRejected>());
      expect(refresher.calls, 0);
      expect(signals, isEmpty);
    },
  );

  test('a refresh finishing after sign-out does not restore tokens', () async {
    final result = coordinator.refresh();
    await store.clear();
    refresher.next.complete(rotated);

    expect(await result, isA<RefreshRejected>());
    expect(await store.read(), isNull);
  });

  test('a failed write still returns the new access token', () async {
    final result = coordinator.refresh();
    storage.failWrites = true;
    refresher.next.complete(rotated);

    final outcome = await result;

    expect((outcome as RefreshSucceeded).accessToken, 'a2');
    expect((await store.read())?.refreshToken, 'r2');
  });

  group('ApiTokenRefresher', () {
    test('posts the refresh token and parses the new pair', () async {
      final api = MockApiClient();
      when(
        () => api.post<Object?>(any(), data: any(named: 'data')),
      ).thenAnswer(
        (_) async => {
          'data': {
            'accessToken': 'new-access',
            'accessTokenExpiresAtUtc': '2026-10-26T19:27:43.0329313Z',
            'expiresInSeconds': 3599,
            'refreshToken': 'new-refresh',
            'refreshTokenExpiresAtUtc': '2026-11-25T18:27:43.0440917Z',
            'user': <String, Object?>{},
          },
          'meta': <String, Object?>{},
        },
      );

      final tokens = await ApiTokenRefresher(api).refresh('old');

      expect(tokens.accessToken, 'new-access');
      expect(tokens.refreshToken, 'new-refresh');
      expect(
        tokens.refreshTokenExpiresAtUtc?.isAfter(DateTime.utc(2026, 11, 25)),
        isTrue,
      );
      verify(
        () => api.post<Object?>(
          'auth/refresh',
          data: {'refreshToken': 'old'},
        ),
      ).called(1);
    });

    test('a malformed body is a ServerException', () {
      expect(
        () => unwrapObject({'data': <String, Object?>{}}, parseAuthTokens),
        throwsA(isA<ServerException>()),
      );
    });
  });
}
