import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/session/user_role.dart';

part 'business_member.freezed.dart';

/// A member of the business (`MemberDto`). [isActive] is false when either
/// the membership or the user account is inactive.
@freezed
abstract class BusinessMember with _$BusinessMember {
  const factory BusinessMember({
    required String userId,
    required String fullName,
    required String email,
    required UserRole role,
    required bool isActive,
    String? phone,
    DateTime? lastLoginAtUtc,
  }) = _BusinessMember;
}
