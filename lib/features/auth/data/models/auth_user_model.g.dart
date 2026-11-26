// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuthUserModel _$AuthUserModelFromJson(Map<String, dynamic> json) =>
    _AuthUserModel(
      id: json['id'] as String,
      fullName: json['fullName'] as String,
      email: json['email'] as String,
      role: $enumDecode(
        _$UserRoleModelEnumMap,
        json['role'],
        unknownValue: UserRoleModel.unknown,
      ),
      businessId: json['businessId'] as String,
      businessName: json['businessName'] as String,
    );

Map<String, dynamic> _$AuthUserModelToJson(_AuthUserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fullName': instance.fullName,
      'email': instance.email,
      'role': _$UserRoleModelEnumMap[instance.role]!,
      'businessId': instance.businessId,
      'businessName': instance.businessName,
    };

const _$UserRoleModelEnumMap = {
  UserRoleModel.owner: 'Owner',
  UserRoleModel.administrator: 'Administrator',
  UserRoleModel.siteSupervisor: 'SiteSupervisor',
  UserRoleModel.viewer: 'Viewer',
  UserRoleModel.unknown: 'Unknown',
};
