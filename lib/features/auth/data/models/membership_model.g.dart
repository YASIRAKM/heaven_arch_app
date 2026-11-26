// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'membership_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MembershipModel _$MembershipModelFromJson(Map<String, dynamic> json) =>
    _MembershipModel(
      businessId: json['businessId'] as String,
      businessName: json['businessName'] as String,
      role: $enumDecode(
        _$UserRoleModelEnumMap,
        json['role'],
        unknownValue: UserRoleModel.unknown,
      ),
      isDefault: json['isDefault'] as bool,
    );

Map<String, dynamic> _$MembershipModelToJson(_MembershipModel instance) =>
    <String, dynamic>{
      'businessId': instance.businessId,
      'businessName': instance.businessName,
      'role': _$UserRoleModelEnumMap[instance.role]!,
      'isDefault': instance.isDefault,
    };

const _$UserRoleModelEnumMap = {
  UserRoleModel.owner: 'Owner',
  UserRoleModel.administrator: 'Administrator',
  UserRoleModel.siteSupervisor: 'SiteSupervisor',
  UserRoleModel.viewer: 'Viewer',
  UserRoleModel.unknown: 'Unknown',
};
