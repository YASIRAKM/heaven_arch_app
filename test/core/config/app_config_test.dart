import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/config/app_config.dart';

void main() {
  group('AppConfig.resolve', () {
    test('dev defaults to the configured Render API under /api/v1/', () {
      final c = AppConfig.resolve(flavor: 'dev', apiBaseUrl: '');
      expect(c.flavor, AppFlavor.dev);
      expect(c.apiBaseUrl, 'https://heaven-arch-backend.onrender.com/api/v1/');
    });

    test('accepts the Android emulator host', () {
      expect(
        AppConfig.resolve(
          flavor: 'dev',
          apiBaseUrl: 'http://10.0.2.2:5020/api/v1',
        ).apiBaseUrl,
        'http://10.0.2.2:5020/api/v1/',
      );
    });

    test('normalises trailing slashes', () {
      expect(
        AppConfig.resolve(
          flavor: 'staging',
          apiBaseUrl: 'https://staging.example.com/api/v1//',
        ).apiBaseUrl,
        'https://staging.example.com/api/v1/',
      );
    });

    test('rejects a URL without /api/v1', () {
      expect(
        () => AppConfig.resolve(
          flavor: 'dev',
          apiBaseUrl: 'http://localhost:5020',
        ),
        throwsArgumentError,
      );
    });

    test('staging and prod require a URL', () {
      expect(
        () => AppConfig.resolve(flavor: 'staging', apiBaseUrl: ''),
        throwsArgumentError,
      );
      expect(
        () => AppConfig.resolve(flavor: 'prod', apiBaseUrl: ''),
        throwsArgumentError,
      );
    });

    test('prod requires https', () {
      expect(
        () => AppConfig.resolve(
          flavor: 'prod',
          apiBaseUrl: 'http://api.example.com/api/v1',
        ),
        throwsArgumentError,
      );
      expect(
        AppConfig.resolve(
          flavor: 'prod',
          apiBaseUrl: 'https://api.example.com/api/v1',
        ).isProduction,
        isTrue,
      );
    });

    test('rejects relative URLs, other schemes and unknown flavors', () {
      expect(
        () => AppConfig.resolve(flavor: 'dev', apiBaseUrl: '/api/v1'),
        throwsArgumentError,
      );
      expect(
        () => AppConfig.resolve(
          flavor: 'dev',
          apiBaseUrl: 'ftp://host/api/v1',
        ),
        throwsArgumentError,
      );
      expect(
        () => AppConfig.resolve(flavor: 'qa', apiBaseUrl: ''),
        throwsArgumentError,
      );
    });

    test('Dio joins both path styles under /api/v1/', () {
      final base = AppConfig.resolve(flavor: 'dev', apiBaseUrl: '').apiBaseUrl;
      for (final path in ['clients', '/clients']) {
        expect(
          RequestOptions(baseUrl: base, path: path).uri.toString(),
          'https://heaven-arch-backend.onrender.com/api/v1/clients',
          reason: path,
        );
      }
    });
  });

  test('fromEnvironment works with no defines (dev default)', () {
    expect(
      AppConfig.fromEnvironment().apiBaseUrl,
      'https://heaven-arch-backend.onrender.com/api/v1/',
    );
  });
}
