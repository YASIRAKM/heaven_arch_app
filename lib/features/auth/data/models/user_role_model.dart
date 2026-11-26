import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:json_annotation/json_annotation.dart';

/// Wire values of the API's `UserRole` (`Domain/Enums/Enums.cs`), sent as
/// PascalCase strings. [unknown] keeps a newer server role from crashing.
@JsonEnum(fieldRename: FieldRename.pascal)
enum UserRoleModel {
  owner,
  administrator,
  siteSupervisor,
  viewer,
  unknown
  ;

  UserRole toEntity() => switch (this) {
    UserRoleModel.owner => UserRole.owner,
    UserRoleModel.administrator => UserRole.administrator,
    UserRoleModel.siteSupervisor => UserRole.siteSupervisor,
    UserRoleModel.viewer => UserRole.viewer,
    UserRoleModel.unknown => UserRole.unknown,
  };
}
