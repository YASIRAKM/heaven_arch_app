import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/auth/data/models/user_role_model.dart';
import 'package:heavens_architecture/features/auth/domain/entities/signed_in_user.dart';

part 'auth_user_model.freezed.dart';
part 'auth_user_model.g.dart';

/// Wire shape of `AuthUserDto`.
@freezed
abstract class AuthUserModel with _$AuthUserModel {
  const factory AuthUserModel({
    required String id,
    required String fullName,
    required String email,
    @JsonKey(unknownEnumValue: UserRoleModel.unknown)
    required UserRoleModel role,
    required String businessId,
    required String businessName,
  }) = _AuthUserModel;

  const AuthUserModel._();

  factory AuthUserModel.fromJson(Json json) => _$AuthUserModelFromJson(json);

  SignedInUser toEntity() => SignedInUser(
    id: id,
    fullName: fullName,
    email: email,
    role: role.toEntity(),
    businessId: businessId,
    businessName: businessName,
  );
}
