// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'me_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MeResponseModel _$MeResponseModelFromJson(Map<String, dynamic> json) =>
    _MeResponseModel(
      id: json['id'] as String,
      fullName: json['fullName'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String?,
      role: $enumDecode(
        _$UserRoleModelEnumMap,
        json['role'],
        unknownValue: UserRoleModel.unknown,
      ),
      business: BusinessSummaryModel.fromJson(
        json['business'] as Map<String, dynamic>,
      ),
      memberships: (json['memberships'] as List<dynamic>)
          .map((e) => MembershipModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MeResponseModelToJson(_MeResponseModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fullName': instance.fullName,
      'email': instance.email,
      'phone': instance.phone,
      'role': _$UserRoleModelEnumMap[instance.role]!,
      'business': instance.business.toJson(),
      'memberships': instance.memberships.map((e) => e.toJson()).toList(),
    };

const _$UserRoleModelEnumMap = {
  UserRoleModel.owner: 'Owner',
  UserRoleModel.administrator: 'Administrator',
  UserRoleModel.siteSupervisor: 'SiteSupervisor',
  UserRoleModel.viewer: 'Viewer',
  UserRoleModel.unknown: 'Unknown',
};
