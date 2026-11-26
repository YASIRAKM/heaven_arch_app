import 'package:heavens_architecture/core/auth/auth_tokens.dart';
import 'package:heavens_architecture/core/auth/token_refresher.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/auth/data/models/auth_user_model.dart';

/// Wire shape of `AuthResponse` (login, register, refresh,
/// switch-business). A plain class rather than `@freezed` so the generated
/// `toString` cannot print the tokens; [toString] here redacts them.
final class AuthResponseModel {
  const AuthResponseModel({required this.tokens, required this.user});

  factory AuthResponseModel.fromJson(Json json) {
    final user = json['user'];
    if (user is! Map<String, dynamic>) {
      throw const ServerException('Unexpected response from the server.');
    }
    return AuthResponseModel(
      tokens: parseAuthTokens(json),
      user: AuthUserModel.fromJson(user),
    );
  }

  final AuthTokens tokens;
  final AuthUserModel user;

  @override
  String toString() => 'AuthResponseModel(tokens: redacted, user: $user)';
}
