import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/auth/auth_tokens.dart';
import 'package:heavens_architecture/core/auth/token_store.dart';
import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:heavens_architecture/features/auth/data/models/auth_request_models.dart';
import 'package:heavens_architecture/features/auth/data/models/auth_response_model.dart';
import 'package:heavens_architecture/features/auth/domain/entities/account.dart';
import 'package:heavens_architecture/features/auth/domain/entities/password_change.dart';
import 'package:heavens_architecture/features/auth/domain/entities/password_reset.dart';
import 'package:heavens_architecture/features/auth/domain/entities/registration.dart';
import 'package:heavens_architecture/features/auth/domain/entities/sign_in_credentials.dart';
import 'package:heavens_architecture/features/auth/domain/entities/signed_in_user.dart';
import 'package:heavens_architecture/features/auth/domain/repositories/auth_repository.dart';

final class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl({
    required AuthRemoteDataSource remote,
    required TokenStore tokens,
  }) : _remote = remote,
       _tokens = tokens;

  final AuthRemoteDataSource _remote;
  final TokenStore _tokens;

  @override
  FutureEither<SignedInUser> signIn(SignInCredentials credentials) => guard(
    () async => _accept(await _remote.login(loginRequestJson(credentials))),
  );

  @override
  FutureEither<SignedInUser> register(Registration registration) => guard(
    () async =>
        _accept(await _remote.register(registerRequestJson(registration))),
  );

  @override
  FutureEither<Account> getAccount() =>
      guard(() async => (await _remote.me()).toEntity());

  @override
  FutureEither<SignedInUser> switchBusiness(String businessId) =>
      guard(() async {
        final previous = await _refreshToken();
        final response = await _remote.switchBusiness(businessId);
        final user = await _accept(response);
        // The server leaves the old family live; revoke it (best effort).
        if (previous != null && previous != response.tokens.refreshToken) {
          await _revokeQuietly(previous);
        }
        return user;
      });

  @override
  FutureEither<Unit> signOut() => guard(() async {
    final sent = await _refreshToken();
    if (sent != null) {
      await _revokeQuietly(sent);
      // A refresh that ran during the logout call rotated the token: revoke
      // the new one too, or it stays live for 30 days.
      final rotated = await _refreshToken();
      if (rotated != null && rotated != sent) await _revokeQuietly(rotated);
    }
    await _clearQuietly();
    return unit;
  });

  @override
  FutureEither<Unit> changePassword(PasswordChange change) => guard(() async {
    await _remote.changePassword(changePasswordRequestJson(change));
    // The server revoked every refresh token (`ChangePasswordAsync`).
    await _clearQuietly();
    return unit;
  });

  @override
  FutureEither<Unit> requestPasswordReset(String email) => guard(() async {
    await _remote.forgotPassword(email);
    return unit;
  });

  @override
  FutureEither<Unit> resetPassword(PasswordReset reset) => guard(() async {
    await _remote.resetPassword(resetPasswordRequestJson(reset));
    // The server revoked every refresh token (`ResetPasswordAsync`).
    await _clearQuietly();
    return unit;
  });

  @override
  FutureEither<bool> hasSavedSession() =>
      guard(() async => (await _tokens.read()) != null);

  Future<SignedInUser> _accept(AuthResponseModel response) async {
    await _saveQuietly(response.tokens);
    return response.user.toEntity();
  }

  Future<String?> _refreshToken() async {
    try {
      return (await _tokens.read())?.refreshToken;
    } on CacheException {
      return null;
    }
  }

  // The store keeps the pair in memory before writing, so a failed write
  // still leaves a working session; only a restart would need a new sign-in.
  Future<void> _saveQuietly(AuthTokens tokens) async {
    try {
      await _tokens.save(tokens);
    } on CacheException {
      return;
    }
  }

  Future<void> _clearQuietly() async {
    try {
      await _tokens.clear();
    } on CacheException {
      return;
    }
  }

  // Revocation is best effort: offline or a 401 still ends the session here.
  Future<void> _revokeQuietly(String refreshToken) async {
    try {
      await _remote.logout(refreshToken);
    } on AppException {
      return;
    }
  }
}
