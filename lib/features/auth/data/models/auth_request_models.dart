import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/auth/domain/entities/password_change.dart';
import 'package:heavens_architecture/features/auth/domain/entities/password_reset.dart';
import 'package:heavens_architecture/features/auth/domain/entities/registration.dart';
import 'package:heavens_architecture/features/auth/domain/entities/sign_in_credentials.dart';

// Request bodies for `/auth`. Plain functions over the domain inputs, with
// no `toString`, so a password never reaches a log. Nulls are sent, as the
// API contract does. `deviceId` stays null: nothing defines a device
// identity (02-logic). Currency and time zone use the server defaults.

/// `LoginRequest`.
Json loginRequestJson(SignInCredentials c) => {
  'email': c.email.trim(),
  'password': c.password,
  'businessId': c.businessId,
  'deviceId': null,
};

/// `RegisterRequest`.
Json registerRequestJson(Registration r) => {
  'businessName': r.businessName.trim(),
  'fullName': r.fullName.trim(),
  'email': r.email.trim(),
  'password': r.password,
  'phone': _blankToNull(r.phone),
  'currency': null,
  'timeZoneId': null,
};

/// `ChangePasswordRequest`.
Json changePasswordRequestJson(PasswordChange c) => {
  'currentPassword': c.currentPassword,
  'newPassword': c.newPassword,
};

/// `ResetPasswordRequest`.
Json resetPasswordRequestJson(PasswordReset r) => {
  'email': r.email.trim(),
  'token': r.token.trim(),
  'newPassword': r.newPassword,
};

String? _blankToNull(String? value) {
  final trimmed = value?.trim();
  return trimmed == null || trimmed.isEmpty ? null : trimmed;
}
