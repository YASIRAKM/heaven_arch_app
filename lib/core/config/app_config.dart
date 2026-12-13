enum AppFlavor { dev, staging, prod }

/// Immutable runtime configuration, read from `--dart-define` values.
///
/// `API_BASE_URL` is the versioned API root and must end in `/api/v1`:
/// ```sh
/// flutter run --dart-define=FLAVOR=dev                       # https://heaven-arch-backend.onrender.com/api/v1
/// flutter run --dart-define=API_BASE_URL=http://localhost:5020/api/v1   # Local API
/// flutter run --dart-define=API_BASE_URL=http://10.0.2.2:5020/api/v1    # Android emulator
/// flutter run --dart-define=FLAVOR=prod --dart-define=API_BASE_URL=https://<host>/api/v1
/// ```
final class AppConfig {
  const AppConfig({
    required this.flavor,
    required this.apiBaseUrl,
    this.connectTimeout = const Duration(seconds: 30),
    this.receiveTimeout = const Duration(seconds: 30),
  });

  /// Reads `FLAVOR` and `API_BASE_URL` and validates them with `AppConfig.resolve`.
  factory AppConfig.fromEnvironment() => AppConfig.resolve(
    flavor: const String.fromEnvironment('FLAVOR', defaultValue: 'dev'),
    apiBaseUrl: const String.fromEnvironment('API_BASE_URL'),
  );

  /// Validates and normalises configuration. Throws [ArgumentError] when:
  /// * the flavor is unknown,
  /// * `staging` or `prod` has no URL (only `dev` has a default),
  /// * the URL is not absolute `http`/`https` or does not end in `/api/v1`,
  /// * `prod` does not use `https`.
  ///
  /// The stored URL always ends in `/`, because Dio concatenates
  /// `baseUrl + path`: `client.get('clients')` and `client.get('/clients')`
  /// then both resolve to `.../api/v1/clients`.
  factory AppConfig.resolve({
    required String flavor,
    required String apiBaseUrl,
  }) {
    final parsedFlavor = AppFlavor.values.asNameMap()[flavor];
    if (parsedFlavor == null) {
      throw ArgumentError.value(flavor, 'FLAVOR', 'Use dev, staging or prod');
    }
    final raw = apiBaseUrl.trim().isEmpty
        ? (parsedFlavor == AppFlavor.dev ? devApiBaseUrl : '')
        : apiBaseUrl.trim();
    if (raw.isEmpty) {
      throw ArgumentError.value(
        apiBaseUrl,
        'API_BASE_URL',
        'Required for ${parsedFlavor.name}; pass --dart-define=API_BASE_URL=https://<host>/api/v1',
      );
    }
    return AppConfig(
      flavor: parsedFlavor,
      apiBaseUrl: _normalise(raw, parsedFlavor),
    );
  }

  /// Default backend API URL when `API_BASE_URL` is not passed. For local
  /// `HeavenArchitecture`, pass `http://localhost:5020/api/v1` (or
  /// `http://10.0.2.2:5020/api/v1` on the Android emulator).
  static const devApiBaseUrl =
      'https://heaven-arch-backend.onrender.com/api/v1';

  static const apiPathSuffix = '/api/v1';

  final AppFlavor flavor;
  final String apiBaseUrl;
  final Duration connectTimeout;
  final Duration receiveTimeout;

  bool get isProduction => flavor == AppFlavor.prod;

  static String _normalise(String raw, AppFlavor flavor) {
    final uri = Uri.tryParse(raw);
    final scheme = uri?.scheme;
    if (uri == null ||
        !uri.hasAuthority ||
        uri.host.isEmpty ||
        (scheme != 'http' && scheme != 'https')) {
      throw ArgumentError.value(
        raw,
        'API_BASE_URL',
        'Must be an absolute http or https URL',
      );
    }
    if (uri.hasQuery || uri.hasFragment) {
      throw ArgumentError.value(
        raw,
        'API_BASE_URL',
        'Must not have a query or fragment',
      );
    }
    var path = uri.path;
    while (path.endsWith('/')) {
      path = path.substring(0, path.length - 1);
    }
    if (!path.endsWith(apiPathSuffix)) {
      throw ArgumentError.value(
        raw,
        'API_BASE_URL',
        'Must end in $apiPathSuffix, e.g. $devApiBaseUrl',
      );
    }
    if (flavor == AppFlavor.prod && scheme != 'https') {
      throw ArgumentError.value(raw, 'API_BASE_URL', 'prod must use https');
    }
    return uri.replace(path: '$path/').toString();
  }
}
