import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/auth/auth_tokens.dart';
import 'package:heavens_architecture/core/auth/persistent_token_store.dart';
import 'package:heavens_architecture/core/constants/app_constants.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/storage/browser_session_storage.dart';

import '../../helpers/auth_fakes.dart';

void main() {
  final expiry = DateTime.utc(2026, 11, 25, 18, 27, 43);
  final pair = AuthTokens(
    accessToken: 'access-1',
    refreshToken: 'refresh-1',
    accessTokenExpiresAtUtc: expiry,
    refreshTokenExpiresAtUtc: expiry,
  );

  late InMemoryKeyValueStorage storage;

  setUp(() => storage = InMemoryKeyValueStorage());

  test('reads nothing when no refresh token is stored', () async {
    final store = PersistentTokenStore(storage, persistAccessToken: true);
    expect(await store.read(), isNull);
  });

  test('native store persists both tokens and reloads them', () async {
    await PersistentTokenStore(storage, persistAccessToken: true).save(pair);

    final reloaded = await PersistentTokenStore(
      storage,
      persistAccessToken: true,
    ).read();

    expect(reloaded?.accessToken, 'access-1');
    expect(reloaded?.refreshToken, 'refresh-1');
    expect(reloaded?.refreshTokenExpiresAtUtc, expiry);
  });

  test('web store keeps the access token in memory only', () async {
    final store = PersistentTokenStore(storage, persistAccessToken: false);
    await store.save(pair);

    expect((await store.read())?.accessToken, 'access-1');
    expect(storage.values.containsKey(StorageKeys.accessToken), isFalse);
    expect(storage.values[StorageKeys.refreshToken], 'refresh-1');

    final afterReload = await PersistentTokenStore(
      storage,
      persistAccessToken: false,
    ).read();
    expect(afterReload?.accessToken, isNull);
    expect(afterReload?.refreshToken, 'refresh-1');
  });

  test('a failed write keeps the new pair in memory and throws', () async {
    final store = PersistentTokenStore(storage, persistAccessToken: true);
    storage.failWrites = true;

    await expectLater(store.save(pair), throwsA(isA<CacheException>()));
    expect((await store.read())?.refreshToken, 'refresh-1');
  });

  test('rotate saves only while the sent refresh token is current', () async {
    final store = PersistentTokenStore(storage, persistAccessToken: true);
    await store.save(pair);
    const next = AuthTokens(accessToken: 'a2', refreshToken: 'r2');

    expect(await store.rotate('stale', next), isFalse);
    expect((await store.read())?.refreshToken, 'refresh-1');
    expect(await store.rotate('refresh-1', next), isTrue);
    expect((await store.read())?.refreshToken, 'r2');
  });

  test('rotate after sign-out does not bring the session back', () async {
    final store = PersistentTokenStore(storage, persistAccessToken: true);
    await store.save(pair);
    await store.clear();

    final saved = await store.rotate(
      'refresh-1',
      const AuthTokens(accessToken: 'a2', refreshToken: 'r2'),
    );

    expect(saved, isFalse);
    expect(await store.read(), isNull);
  });

  test('clear removes only the token keys', () async {
    storage.values[StorageKeys.themeMode] = 'dark';
    final store = PersistentTokenStore(storage, persistAccessToken: true);
    await store.save(pair);

    await store.clear();

    expect(await store.read(), isNull);
    expect(storage.values, {StorageKeys.themeMode: 'dark'});
  });

  test('toString never prints a token', () {
    expect(pair.toString(), isNot(contains('access-1')));
    expect(pair.toString(), isNot(contains('refresh-1')));
  });

  test('browser session storage is absent off the web', () {
    expect(createBrowserSessionStorage(), isNull);
  });
}
