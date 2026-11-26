import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/auth/domain/entities/account.dart';
import 'package:heavens_architecture/features/auth/domain/entities/password_change.dart';
import 'package:heavens_architecture/features/auth/domain/entities/password_reset.dart';
import 'package:heavens_architecture/features/auth/domain/entities/registration.dart';
import 'package:heavens_architecture/features/auth/domain/entities/sign_in_credentials.dart';
import 'package:heavens_architecture/features/auth/domain/entities/signed_in_user.dart';

/// The Auth API (`/auth`). Implementations save and clear tokens
/// themselves; callers only ever see who is signed in.
abstract interface class AuthRepository {
  /// Signs in and saves the new token pair.
  FutureEither<SignedInUser> signIn(SignInCredentials credentials);

  /// Creates a business and its owner, then saves the token pair.
  FutureEither<SignedInUser> register(Registration registration);

  /// The signed-in person and their memberships.
  FutureEither<Account> getAccount();

  /// Moves the session to another membership. The old refresh token is
  /// revoked afterwards, because the server leaves it live.
  FutureEither<SignedInUser> switchBusiness(String businessId);

  /// Revokes this device's refresh token and forgets local tokens. Local
  /// tokens are cleared even when the server cannot be reached.
  FutureEither<Unit> signOut();

  /// Changes the password. The server revokes every refresh token, so local
  /// tokens are cleared on success.
  FutureEither<Unit> changePassword(PasswordChange change);

  /// Asks for a reset code. The server answers the same whether or not the
  /// account exists.
  FutureEither<Unit> requestPasswordReset(String email);

  /// Sets a new password with an emailed code. The server revokes every
  /// refresh token, so local tokens are cleared on success.
  FutureEither<Unit> resetPassword(PasswordReset reset);

  /// Whether a refresh token from an earlier session is stored.
  FutureEither<bool> hasSavedSession();
}
