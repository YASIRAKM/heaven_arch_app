import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/auth/anonymous_endpoints.dart';

void main() {
  test('matches the anonymous auth endpoints in any path form', () {
    for (final path in [
      'auth/login',
      '/auth/login',
      'auth/refresh',
      'http://api.test/api/v1/auth/register',
      'auth/forgot-password/',
      'auth/google/start?returnUrl=x',
    ]) {
      expect(AnonymousEndpoints.matches(path), isTrue, reason: path);
    }
  });

  test('does not match protected endpoints', () {
    for (final path in [
      'auth/me',
      'auth/logout',
      'auth/switch-business',
      'auth/change-password',
      'projects',
    ]) {
      expect(AnonymousEndpoints.matches(path), isFalse, reason: path);
    }
  });
}
