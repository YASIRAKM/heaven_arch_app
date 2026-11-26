import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:heavens_architecture/core/auth/persistent_token_store.dart';
import 'package:heavens_architecture/core/auth/session_expiry.dart';
import 'package:heavens_architecture/core/auth/token_refresh_coordinator.dart';
import 'package:heavens_architecture/core/auth/token_refresher.dart';
import 'package:heavens_architecture/core/auth/token_store.dart';
import 'package:heavens_architecture/core/config/app_config.dart';
import 'package:heavens_architecture/core/logging/app_logger.dart';
import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/dio_api_client.dart';
import 'package:heavens_architecture/core/network/interceptors/auth_interceptor.dart';
import 'package:heavens_architecture/core/network/interceptors/logging_interceptor.dart';
import 'package:heavens_architecture/core/network/network_info.dart';
import 'package:heavens_architecture/core/platform/platform_info.dart';
import 'package:heavens_architecture/core/storage/browser_session_storage.dart';
import 'package:heavens_architecture/core/storage/key_value_storage.dart';
import 'package:heavens_architecture/core/storage/secure_storage.dart';
import 'package:heavens_architecture/core/storage/shared_prefs_storage.dart';
import 'package:heavens_architecture/core/utils/idempotency_key_generator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'core_providers.g.dart';

// Composition root for core services. Every provider exposes an ABSTRACTION
// and wires its concrete implementation here, so consumers and tests depend
// only on interfaces (DIP) and can override any of them.

@Riverpod(keepAlive: true)
AppConfig appConfig(Ref ref) => AppConfig.fromEnvironment();

@Riverpod(keepAlive: true)
AppLogger appLogger(Ref ref) => ConsoleAppLogger();

/// Must be overridden in `bootstrap.dart` with an initialized instance.
@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) => throw UnimplementedError(
  'sharedPreferencesProvider must be overridden in bootstrap()',
);

@Riverpod(keepAlive: true)
PlatformInfo platformInfo(Ref ref) => const DefaultPlatformInfo();

Dio _baseDio(Ref ref) {
  final config = ref.watch(appConfigProvider);
  final dio = Dio(
    BaseOptions(
      baseUrl: config.apiBaseUrl,
      connectTimeout: config.connectTimeout,
      receiveTimeout: config.receiveTimeout,
      headers: const {'Accept': 'application/json'},
    ),
  );
  if (!config.isProduction) {
    dio.interceptors.add(LoggingInterceptor(ref.watch(appLoggerProvider)));
  }
  ref.onDispose(dio.close);
  return dio;
}

/// The Dio every data source uses: adds the bearer token and refreshes it
/// once on 401 (`AuthInterceptor`).
@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final dio = _baseDio(ref);
  dio.interceptors.insert(
    0,
    AuthInterceptor(
      store: ref.watch(tokenStoreProvider),
      coordinator: ref.watch(tokenRefreshCoordinatorProvider),
      retry: dio.fetch,
    ),
  );
  return dio;
}

/// A separate Dio with no auth interceptor, used only for `auth/refresh`, so
/// a refresh can never recurse into itself.
@Riverpod(keepAlive: true)
Dio refreshDio(Ref ref) => _baseDio(ref);

/// Where tokens live. Web: refresh token in per-tab `sessionStorage`, access
/// token in memory only. Mobile and desktop: both in secure OS storage.
/// (User decision, 2026-11-19; `docs/features/foundation/f5-auth.md`.)
@Riverpod(keepAlive: true)
TokenStore tokenStore(Ref ref) {
  final browser = createBrowserSessionStorage();
  return browser != null
      ? PersistentTokenStore(browser, persistAccessToken: false)
      : PersistentTokenStore(
          ref.watch(secureStorageProvider),
          persistAccessToken: true,
        );
}

/// Tells the session owner that the network layer ended the session.
@Riverpod(keepAlive: true)
SessionExpiry sessionExpiry(Ref ref) {
  final expiry = SessionExpiry();
  ref.onDispose(expiry.dispose);
  return expiry;
}

@Riverpod(keepAlive: true)
TokenRefresher tokenRefresher(Ref ref) =>
    ApiTokenRefresher(DioApiClient(ref.watch(refreshDioProvider)));

@Riverpod(keepAlive: true)
TokenRefreshCoordinator tokenRefreshCoordinator(Ref ref) =>
    TokenRefreshCoordinator(
      store: ref.watch(tokenStoreProvider),
      refresher: ref.watch(tokenRefresherProvider),
      expiry: ref.watch(sessionExpiryProvider),
      logger: ref.watch(appLoggerProvider),
    );

@Riverpod(keepAlive: true)
ApiClient apiClient(Ref ref) => DioApiClient(ref.watch(dioProvider));

/// Creates one key per logical submit for idempotent writes.
@Riverpod(keepAlive: true)
IdempotencyKeyGenerator idempotencyKeyGenerator(Ref ref) =>
    RandomIdempotencyKeyGenerator();

@Riverpod(keepAlive: true)
NetworkInfo networkInfo(Ref ref) => ConnectivityNetworkInfo(Connectivity());

/// Non-sensitive key/value storage.
@Riverpod(keepAlive: true)
KeyValueStorage localStorage(Ref ref) =>
    SharedPrefsStorage(ref.watch(sharedPreferencesProvider));

/// Encrypted key/value storage for tokens and secrets.
@Riverpod(keepAlive: true)
KeyValueStorage secureStorage(Ref ref) => const SecureStorage(
  FlutterSecureStorage(
    // Tokens stay on this device: never restored to another one from a
    // backup, and readable after the first unlock for background refreshes.
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
    mOptions: MacOsOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  ),
);
