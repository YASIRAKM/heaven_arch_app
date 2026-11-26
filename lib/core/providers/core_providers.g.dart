// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'core_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(appConfig)
final appConfigProvider = AppConfigProvider._();

final class AppConfigProvider
    extends $FunctionalProvider<AppConfig, AppConfig, AppConfig>
    with $Provider<AppConfig> {
  AppConfigProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appConfigProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appConfigHash();

  @$internal
  @override
  $ProviderElement<AppConfig> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppConfig create(Ref ref) {
    return appConfig(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppConfig value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppConfig>(value),
    );
  }
}

String _$appConfigHash() => r'87f9d20a2d92252672162b2ce97547b7b2479239';

@ProviderFor(appLogger)
final appLoggerProvider = AppLoggerProvider._();

final class AppLoggerProvider
    extends $FunctionalProvider<AppLogger, AppLogger, AppLogger>
    with $Provider<AppLogger> {
  AppLoggerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appLoggerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appLoggerHash();

  @$internal
  @override
  $ProviderElement<AppLogger> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppLogger create(Ref ref) {
    return appLogger(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppLogger value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppLogger>(value),
    );
  }
}

String _$appLoggerHash() => r'788c53a233d2c22470b8e1b317eb65ec7d08c764';

/// Must be overridden in `bootstrap.dart` with an initialized instance.

@ProviderFor(sharedPreferences)
final sharedPreferencesProvider = SharedPreferencesProvider._();

/// Must be overridden in `bootstrap.dart` with an initialized instance.

final class SharedPreferencesProvider
    extends
        $FunctionalProvider<
          SharedPreferences,
          SharedPreferences,
          SharedPreferences
        >
    with $Provider<SharedPreferences> {
  /// Must be overridden in `bootstrap.dart` with an initialized instance.
  SharedPreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedPreferencesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedPreferencesHash();

  @$internal
  @override
  $ProviderElement<SharedPreferences> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SharedPreferences create(Ref ref) {
    return sharedPreferences(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SharedPreferences value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SharedPreferences>(value),
    );
  }
}

String _$sharedPreferencesHash() => r'e17acf9a132446d37cf576d80c59210fb3ac4ce0';

@ProviderFor(platformInfo)
final platformInfoProvider = PlatformInfoProvider._();

final class PlatformInfoProvider
    extends $FunctionalProvider<PlatformInfo, PlatformInfo, PlatformInfo>
    with $Provider<PlatformInfo> {
  PlatformInfoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'platformInfoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$platformInfoHash();

  @$internal
  @override
  $ProviderElement<PlatformInfo> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PlatformInfo create(Ref ref) {
    return platformInfo(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PlatformInfo value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PlatformInfo>(value),
    );
  }
}

String _$platformInfoHash() => r'cb10773154b1795841c75d344ed08c4bfc81ee12';

/// The Dio every data source uses: adds the bearer token and refreshes it
/// once on 401 (`AuthInterceptor`).

@ProviderFor(dio)
final dioProvider = DioProvider._();

/// The Dio every data source uses: adds the bearer token and refreshes it
/// once on 401 (`AuthInterceptor`).

final class DioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// The Dio every data source uses: adds the bearer token and refreshes it
  /// once on 401 (`AuthInterceptor`).
  DioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return dio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$dioHash() => r'1cce4eb2efef6e32bd7ee43830e70dd62012dca6';

/// A separate Dio with no auth interceptor, used only for `auth/refresh`, so
/// a refresh can never recurse into itself.

@ProviderFor(refreshDio)
final refreshDioProvider = RefreshDioProvider._();

/// A separate Dio with no auth interceptor, used only for `auth/refresh`, so
/// a refresh can never recurse into itself.

final class RefreshDioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// A separate Dio with no auth interceptor, used only for `auth/refresh`, so
  /// a refresh can never recurse into itself.
  RefreshDioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'refreshDioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$refreshDioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return refreshDio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$refreshDioHash() => r'978e722d071f2766b7588089771da1089228e159';

/// Where tokens live. Web: refresh token in per-tab `sessionStorage`, access
/// token in memory only. Mobile and desktop: both in secure OS storage.
/// (User decision, 2026-11-19; `docs/features/foundation/f5-auth.md`.)

@ProviderFor(tokenStore)
final tokenStoreProvider = TokenStoreProvider._();

/// Where tokens live. Web: refresh token in per-tab `sessionStorage`, access
/// token in memory only. Mobile and desktop: both in secure OS storage.
/// (User decision, 2026-11-19; `docs/features/foundation/f5-auth.md`.)

final class TokenStoreProvider
    extends $FunctionalProvider<TokenStore, TokenStore, TokenStore>
    with $Provider<TokenStore> {
  /// Where tokens live. Web: refresh token in per-tab `sessionStorage`, access
  /// token in memory only. Mobile and desktop: both in secure OS storage.
  /// (User decision, 2026-11-19; `docs/features/foundation/f5-auth.md`.)
  TokenStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tokenStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tokenStoreHash();

  @$internal
  @override
  $ProviderElement<TokenStore> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TokenStore create(Ref ref) {
    return tokenStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TokenStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TokenStore>(value),
    );
  }
}

String _$tokenStoreHash() => r'935cefc83226682edce2ccc286d81c7324340d8b';

/// Tells the session owner that the network layer ended the session.

@ProviderFor(sessionExpiry)
final sessionExpiryProvider = SessionExpiryProvider._();

/// Tells the session owner that the network layer ended the session.

final class SessionExpiryProvider
    extends $FunctionalProvider<SessionExpiry, SessionExpiry, SessionExpiry>
    with $Provider<SessionExpiry> {
  /// Tells the session owner that the network layer ended the session.
  SessionExpiryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionExpiryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionExpiryHash();

  @$internal
  @override
  $ProviderElement<SessionExpiry> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SessionExpiry create(Ref ref) {
    return sessionExpiry(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionExpiry value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SessionExpiry>(value),
    );
  }
}

String _$sessionExpiryHash() => r'403aa319f56f3f55dc2965b42b3d863c219bd1c6';

@ProviderFor(tokenRefresher)
final tokenRefresherProvider = TokenRefresherProvider._();

final class TokenRefresherProvider
    extends $FunctionalProvider<TokenRefresher, TokenRefresher, TokenRefresher>
    with $Provider<TokenRefresher> {
  TokenRefresherProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tokenRefresherProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tokenRefresherHash();

  @$internal
  @override
  $ProviderElement<TokenRefresher> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TokenRefresher create(Ref ref) {
    return tokenRefresher(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TokenRefresher value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TokenRefresher>(value),
    );
  }
}

String _$tokenRefresherHash() => r'f88c8982a868e22b600afd485f9f6dce119eda4a';

@ProviderFor(tokenRefreshCoordinator)
final tokenRefreshCoordinatorProvider = TokenRefreshCoordinatorProvider._();

final class TokenRefreshCoordinatorProvider
    extends
        $FunctionalProvider<
          TokenRefreshCoordinator,
          TokenRefreshCoordinator,
          TokenRefreshCoordinator
        >
    with $Provider<TokenRefreshCoordinator> {
  TokenRefreshCoordinatorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tokenRefreshCoordinatorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tokenRefreshCoordinatorHash();

  @$internal
  @override
  $ProviderElement<TokenRefreshCoordinator> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  TokenRefreshCoordinator create(Ref ref) {
    return tokenRefreshCoordinator(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TokenRefreshCoordinator value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TokenRefreshCoordinator>(value),
    );
  }
}

String _$tokenRefreshCoordinatorHash() =>
    r'6408f30c1dc1833ddd88aa99c1bfa5eacc54ddde';

@ProviderFor(apiClient)
final apiClientProvider = ApiClientProvider._();

final class ApiClientProvider
    extends $FunctionalProvider<ApiClient, ApiClient, ApiClient>
    with $Provider<ApiClient> {
  ApiClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'apiClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$apiClientHash();

  @$internal
  @override
  $ProviderElement<ApiClient> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ApiClient create(Ref ref) {
    return apiClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ApiClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ApiClient>(value),
    );
  }
}

String _$apiClientHash() => r'3c7df85146d042ab89286a6e454e50ed2522c578';

/// Creates one key per logical submit for idempotent writes.

@ProviderFor(idempotencyKeyGenerator)
final idempotencyKeyGeneratorProvider = IdempotencyKeyGeneratorProvider._();

/// Creates one key per logical submit for idempotent writes.

final class IdempotencyKeyGeneratorProvider
    extends
        $FunctionalProvider<
          IdempotencyKeyGenerator,
          IdempotencyKeyGenerator,
          IdempotencyKeyGenerator
        >
    with $Provider<IdempotencyKeyGenerator> {
  /// Creates one key per logical submit for idempotent writes.
  IdempotencyKeyGeneratorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'idempotencyKeyGeneratorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$idempotencyKeyGeneratorHash();

  @$internal
  @override
  $ProviderElement<IdempotencyKeyGenerator> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  IdempotencyKeyGenerator create(Ref ref) {
    return idempotencyKeyGenerator(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IdempotencyKeyGenerator value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IdempotencyKeyGenerator>(value),
    );
  }
}

String _$idempotencyKeyGeneratorHash() =>
    r'8e82a92fba93c0a1fba446142bd2960050326037';

@ProviderFor(networkInfo)
final networkInfoProvider = NetworkInfoProvider._();

final class NetworkInfoProvider
    extends $FunctionalProvider<NetworkInfo, NetworkInfo, NetworkInfo>
    with $Provider<NetworkInfo> {
  NetworkInfoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'networkInfoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$networkInfoHash();

  @$internal
  @override
  $ProviderElement<NetworkInfo> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NetworkInfo create(Ref ref) {
    return networkInfo(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NetworkInfo value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NetworkInfo>(value),
    );
  }
}

String _$networkInfoHash() => r'827baff13b8d903624b678046acf8602464fda8b';

/// Non-sensitive key/value storage.

@ProviderFor(localStorage)
final localStorageProvider = LocalStorageProvider._();

/// Non-sensitive key/value storage.

final class LocalStorageProvider
    extends
        $FunctionalProvider<KeyValueStorage, KeyValueStorage, KeyValueStorage>
    with $Provider<KeyValueStorage> {
  /// Non-sensitive key/value storage.
  LocalStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localStorageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localStorageHash();

  @$internal
  @override
  $ProviderElement<KeyValueStorage> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  KeyValueStorage create(Ref ref) {
    return localStorage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(KeyValueStorage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<KeyValueStorage>(value),
    );
  }
}

String _$localStorageHash() => r'55ad501880d49712b890050613fe02355bd88ca1';

/// Encrypted key/value storage for tokens and secrets.

@ProviderFor(secureStorage)
final secureStorageProvider = SecureStorageProvider._();

/// Encrypted key/value storage for tokens and secrets.

final class SecureStorageProvider
    extends
        $FunctionalProvider<KeyValueStorage, KeyValueStorage, KeyValueStorage>
    with $Provider<KeyValueStorage> {
  /// Encrypted key/value storage for tokens and secrets.
  SecureStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'secureStorageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$secureStorageHash();

  @$internal
  @override
  $ProviderElement<KeyValueStorage> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  KeyValueStorage create(Ref ref) {
    return secureStorage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(KeyValueStorage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<KeyValueStorage>(value),
    );
  }
}

String _$secureStorageHash() => r'90ae2f39425a439b9fe3db2904cd5e7ab7fc38ea';
