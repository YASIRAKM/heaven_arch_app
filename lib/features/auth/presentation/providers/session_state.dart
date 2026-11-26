import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/auth/domain/entities/account.dart';

part 'session_state.freezed.dart';

/// Why the person is signed out, for the notice on the sign-in screen.
enum SignOutReason {
  /// They chose Sign out.
  signedOut,

  /// The refresh token expired or was rejected.
  sessionExpired,

  /// The refresh token was reused elsewhere and the server revoked the
  /// whole family.
  sessionRevoked,

  /// They changed their password, which revokes every session.
  passwordChanged,
}

/// The app-wide session, as the router guard and the shell see it.
@freezed
sealed class SessionState with _$SessionState {
  /// Loading a saved session at startup, after a retry or after a business
  /// switch. The guard shows the session loading screen.
  const factory SessionState.restoring() = SessionRestoring;

  /// No session. [reason] is null when nobody signed in yet.
  const factory SessionState.signedOut({SignOutReason? reason}) =
      SessionSignedOut;

  /// Signed in to [Account.business].
  const factory SessionState.active({
    required Account account,
    @Default(false) bool isSigningOut,
  }) = SessionActive;

  /// Tokens are kept but the account could not be loaded (offline, server
  /// error). Being offline is not a sign-out; the person can retry.
  const factory SessionState.restoreFailed({required Failure failure}) =
      SessionRestoreFailed;
}
