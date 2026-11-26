import 'package:heavens_architecture/core/json/json_read.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_member.dart';

/// Wire form of `MemberDto(UserId, FullName, Email, Phone, Role, IsActive,
/// LastLoginAtUtc)`. `role` is the PascalCase `UserRole` name.
final class BusinessMemberModel {
  const BusinessMemberModel({
    required this.userId,
    required this.fullName,
    required this.email,
    required this.role,
    required this.isActive,
    this.phone,
    this.lastLoginAtUtc,
  });

  factory BusinessMemberModel.fromJson(Json json) => BusinessMemberModel(
    userId: json.str('userId'),
    fullName: json.str('fullName'),
    email: json.str('email'),
    phone: json.strOrNull('phone'),
    role: json.readEnum('role', UserRole.values, UserRole.unknown),
    isActive: json.boolean('isActive'),
    lastLoginAtUtc: json.utcOrNull('lastLoginAtUtc'),
  );

  final String userId;
  final String fullName;
  final String email;
  final String? phone;
  final UserRole role;
  final bool isActive;
  final DateTime? lastLoginAtUtc;

  Json toJson() => {
    'userId': userId,
    'fullName': fullName,
    'email': email,
    'phone': phone,
    'role': enumToWire(role),
    'isActive': isActive,
    'lastLoginAtUtc': const NullableUtcDateTimeConverter().toJson(
      lastLoginAtUtc,
    ),
  };

  BusinessMember toEntity() => BusinessMember(
    userId: userId,
    fullName: fullName,
    email: email,
    phone: phone,
    role: role,
    isActive: isActive,
    lastLoginAtUtc: lastLoginAtUtc,
  );
}
