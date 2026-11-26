import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/auth/data/models/auth_response_model.dart';
import 'package:heavens_architecture/features/auth/data/models/me_response_model.dart';

/// Calls `/auth` on the WorkLedger API (`AuthController`). Throws
/// `ServerException` or `NetworkException`. `auth/refresh` is not here: core's
/// `TokenRefresher` owns it.
abstract interface class AuthRemoteDataSource {
  Future<AuthResponseModel> login(Json body);

  Future<AuthResponseModel> register(Json body);

  Future<MeResponseModel> me();

  Future<AuthResponseModel> switchBusiness(String businessId);

  /// Revokes [refreshToken]. Never called without one: an empty body makes
  /// the server revoke every device.
  Future<void> logout(String refreshToken);

  Future<void> changePassword(Json body);

  Future<void> forgotPassword(String email);

  Future<void> resetPassword(Json body);
}

final class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl(this._api);

  final ApiClient _api;

  // Relative to the `/api/v1/` base URL, so no leading slash.
  static const loginPath = 'auth/login';
  static const registerPath = 'auth/register';
  static const mePath = 'auth/me';
  static const switchBusinessPath = 'auth/switch-business';
  static const logoutPath = 'auth/logout';
  static const changePasswordPath = 'auth/change-password';
  static const forgotPasswordPath = 'auth/forgot-password';
  static const resetPasswordPath = 'auth/reset-password';

  @override
  Future<AuthResponseModel> login(Json body) async => unwrapObject(
    await _api.post<Object?>(loginPath, data: body),
    AuthResponseModel.fromJson,
  );

  @override
  Future<AuthResponseModel> register(Json body) async => unwrapObject(
    await _api.post<Object?>(registerPath, data: body),
    AuthResponseModel.fromJson,
  );

  @override
  Future<MeResponseModel> me() async =>
      unwrapObject(await _api.get<Object?>(mePath), MeResponseModel.fromJson);

  @override
  Future<AuthResponseModel> switchBusiness(String businessId) async =>
      unwrapObject(
        await _api.post<Object?>(
          switchBusinessPath,
          data: {'businessId': businessId},
        ),
        AuthResponseModel.fromJson,
      );

  @override
  Future<void> logout(String refreshToken) =>
      _api.post<Object?>(logoutPath, data: {'refreshToken': refreshToken});

  @override
  Future<void> changePassword(Json body) =>
      _api.post<Object?>(changePasswordPath, data: body);

  @override
  Future<void> forgotPassword(String email) =>
      _api.post<Object?>(forgotPasswordPath, data: {'email': email.trim()});

  @override
  Future<void> resetPassword(Json body) =>
      _api.post<Object?>(resetPasswordPath, data: body);
}
