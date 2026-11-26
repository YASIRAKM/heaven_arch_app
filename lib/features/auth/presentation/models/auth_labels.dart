import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_state.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';

/// Display text for the auth screens.
abstract final class AuthLabels {
  static String role(UserRole role) => switch (role) {
    UserRole.owner => 'Owner',
    UserRole.administrator => 'Administrator',
    UserRole.siteSupervisor => 'Site supervisor',
    UserRole.viewer => 'Viewer',
    UserRole.unknown => 'Member',
  };

  /// Why the person is on the sign-in screen, or null for a plain visit.
  static String? signOutNotice(SignOutReason? reason) => switch (reason) {
    null || SignOutReason.signedOut => null,
    SignOutReason.sessionExpired =>
      'Your session expired. Sign in again to continue.',
    SignOutReason.sessionRevoked =>
      'You were signed out because this session was used elsewhere. '
          'Sign in again.',
    SignOutReason.passwordChanged =>
      'Password changed. Sign in with your new password.',
  };

  /// Title of the session screen when the account could not be loaded.
  /// Only a failed connection is "could not reach"; a 403 (no active
  /// membership) or a server error did reach WorkLedger.
  static String restoreFailedTitle(Failure failure) => switch (failure) {
    NetworkFailure() => 'Could not reach WorkLedger',
    _ => 'Could not load your account',
  };

  /// Form-level message: validation failures show on their fields instead.
  static String? formError(Failure? failure) => switch (failure) {
    null => null,
    ValidationFailure(:final fields) when fields.isNotEmpty => null,
    // The server sends no Retry-After, so no wait time is promised.
    RateLimitedFailure() => 'Too many attempts. Wait a minute, then try again.',
    final f => failureMessage(f),
  };

  /// Field errors from the server, keyed by API field name. A duplicate
  /// email on register has no `fields`, so it is placed on the email field.
  static Map<String, String> fieldErrors(Failure? failure) => switch (failure) {
    null => const {},
    ConflictFailure(code: ApiErrorCodes.duplicateRecord, :final message) => {
      'email': message,
    },
    final f => failureFieldErrors(f),
  };
}
