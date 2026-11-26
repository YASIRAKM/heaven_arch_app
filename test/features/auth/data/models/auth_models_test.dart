import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/auth/data/models/auth_request_models.dart';
import 'package:heavens_architecture/features/auth/data/models/auth_response_model.dart';
import 'package:heavens_architecture/features/auth/data/models/me_response_model.dart';
import 'package:heavens_architecture/features/auth/domain/entities/password_change.dart';
import 'package:heavens_architecture/features/auth/domain/entities/password_reset.dart';
import 'package:heavens_architecture/features/auth/domain/entities/registration.dart';
import 'package:heavens_architecture/features/auth/domain/entities/sign_in_credentials.dart';

import '../auth_wire_fixtures.dart';

void main() {
  group('AuthResponseModel', () {
    test('parses the api-examples login payload', () {
      final model = AuthResponseModel.fromJson(authResponseJson());

      expect(model.tokens.accessToken, 'eyJhbGciOiJIUzI1NiIs…');
      expect(model.tokens.refreshToken, 'q8Zt…(opaque, 64 chars)');
      expect(
        model.tokens.refreshTokenExpiresAtUtc,
        DateTime.parse('2026-11-25T18:27:43.0440917Z'),
      );
      expect(model.tokens.refreshTokenExpiresAtUtc!.isUtc, isTrue);
      final user = model.user.toEntity();
      expect(user.role, UserRole.owner);
      expect(user.businessId, '22222222-2222-4222-8222-222222222222');
      expect(user.businessName, 'Heaven Architecture');
    });

    test('maps an unknown role to UserRole.unknown', () {
      final model = AuthResponseModel.fromJson(
        authResponseJson(role: 'Auditor'),
      );

      expect(model.user.toEntity().role, UserRole.unknown);
    });

    test('maps SiteSupervisor', () {
      final model = AuthResponseModel.fromJson(
        authResponseJson(role: 'SiteSupervisor'),
      );

      expect(model.user.toEntity().role, UserRole.siteSupervisor);
    });

    test('throws ServerException when the user is missing', () {
      final json = authResponseJson()..remove('user');

      expect(
        () => AuthResponseModel.fromJson(json),
        throwsA(isA<ServerException>()),
      );
    });

    test('never prints the tokens', () {
      final model = AuthResponseModel.fromJson(authResponseJson());

      expect(model.toString(), isNot(contains('q8Zt')));
      expect(model.toString(), isNot(contains('eyJ')));
    });
  });

  group('MeResponseModel', () {
    test('round-trips the api-examples me payload', () {
      final model = MeResponseModel.fromJson(meResponseJson());

      expect(MeResponseModel.fromJson(model.toJson()), model);
    });

    test('converts to an Account', () {
      final account = MeResponseModel.fromJson(meResponseJson()).toEntity();

      expect(account.role, UserRole.owner);
      expect(account.phone, isNull);
      expect(account.business.currency, 'INR');
      expect(account.memberships.single.isDefault, isTrue);
      expect(account.memberships.single.role, UserRole.owner);
    });

    test('maps an unknown role to UserRole.unknown', () {
      final account = MeResponseModel.fromJson(
        meResponseJson(role: 'Auditor'),
      ).toEntity();

      expect(account.role, UserRole.unknown);
      expect(account.memberships.single.role, UserRole.unknown);
    });
  });

  group('request bodies', () {
    test('login trims the email and sends businessId and a null deviceId', () {
      final json = loginRequestJson(
        const SignInCredentials(
          email: ' owner@heavenarchitecture.local ',
          password: ' Owner@12345 ',
          businessId: 'b-2',
        ),
      );

      expect(json, {
        'email': 'owner@heavenarchitecture.local',
        'password': ' Owner@12345 ',
        'businessId': 'b-2',
        'deviceId': null,
      });
    });

    test('register sends a blank phone as null and server defaults', () {
      final json = registerRequestJson(
        const Registration(
          businessName: ' New Co ',
          fullName: 'Asha Rao',
          email: 'asha@example.com',
          password: 'Passw0rd!123',
          phone: '  ',
        ),
      );

      expect(json, {
        'businessName': 'New Co',
        'fullName': 'Asha Rao',
        'email': 'asha@example.com',
        'password': 'Passw0rd!123',
        'phone': null,
        'currency': null,
        'timeZoneId': null,
      });
    });

    test('change and reset password match the C# records', () {
      expect(
        changePasswordRequestJson(
          const PasswordChange(currentPassword: 'old', newPassword: 'new'),
        ),
        {'currentPassword': 'old', 'newPassword': 'new'},
      );
      expect(
        resetPasswordRequestJson(
          const PasswordReset(
            email: ' a@b.c ',
            token: ' 123456 ',
            newPassword: 'new',
          ),
        ),
        {'email': 'a@b.c', 'token': '123456', 'newPassword': 'new'},
      );
    });
  });
}
