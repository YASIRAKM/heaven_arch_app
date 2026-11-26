import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/auth/presentation/validators/auth_validators.dart';

void main() {
  group('email', () {
    test('accepts a normal address', () {
      expect(AuthValidators.email('owner@example.com'), isNull);
    });

    test('ignores surrounding spaces, which the server trims', () {
      expect(AuthValidators.email('  owner@example.com '), isNull);
    });

    test('rejects empty and blank', () {
      expect(AuthValidators.email(null), isNotNull);
      expect(AuthValidators.email('   '), isNotNull);
    });

    test('rejects a value without @', () {
      expect(AuthValidators.email('owner.example.com'), isNotNull);
    });

    test('allows 256 characters and rejects 257', () {
      String ofLength(int n) => '${'a' * (n - 2)}@b';
      expect(AuthValidators.email(ofLength(256)), isNull);
      expect(AuthValidators.email(ofLength(257)), isNotNull);
    });
  });

  group('newPassword', () {
    test('rejects 7 characters and accepts 8', () {
      expect(AuthValidators.newPassword('a' * 7), isNotNull);
      expect(AuthValidators.newPassword('a' * 8), isNull);
    });

    test('accepts 128 characters and rejects 129', () {
      expect(AuthValidators.newPassword('a' * 128), isNull);
      expect(AuthValidators.newPassword('a' * 129), isNotNull);
    });

    test('rejects a blank password, as NotEmpty does on the server', () {
      expect(AuthValidators.newPassword(' ' * 10), isNotNull);
    });

    test('adds no rules beyond length', () {
      expect(AuthValidators.newPassword('alllowercase'), isNull);
    });
  });

  group('existingPassword', () {
    test('requires a value', () {
      expect(AuthValidators.existingPassword(''), isNotNull);
    });

    test('does not apply the length rule', () {
      expect(AuthValidators.existingPassword('short'), isNull);
    });
  });

  group('names', () {
    test('businessName is required and capped at 200', () {
      expect(AuthValidators.businessName(''), isNotNull);
      expect(AuthValidators.businessName('a' * 200), isNull);
      expect(AuthValidators.businessName('a' * 201), isNotNull);
    });

    test('fullName is required and capped at 200', () {
      expect(AuthValidators.fullName(''), isNotNull);
      expect(AuthValidators.fullName('a' * 200), isNull);
      expect(AuthValidators.fullName('a' * 201), isNotNull);
    });
  });

  group('phone', () {
    test('is optional', () {
      expect(AuthValidators.phone(''), isNull);
      expect(AuthValidators.phone(null), isNull);
    });

    test('is capped at 50', () {
      expect(AuthValidators.phone('1' * 50), isNull);
      expect(AuthValidators.phone('1' * 51), isNotNull);
    });
  });

  group('resetCode', () {
    test('is required', () {
      expect(AuthValidators.resetCode('  '), isNotNull);
      expect(AuthValidators.resetCode('abc'), isNull);
    });
  });
}
