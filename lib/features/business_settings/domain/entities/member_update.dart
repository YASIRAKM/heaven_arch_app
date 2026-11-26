import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/session/user_role.dart';

part 'member_update.freezed.dart';

/// Changes a member's role or deactivates them
/// (`PUT /business/members/{userId}` with `UpdateMemberRequest`).
///
/// The server refuses to demote or deactivate the last active Owner
/// (`BUSINESS_RULE_VIOLATION`); that rule is not repeated here.
@freezed
abstract class MemberUpdate with _$MemberUpdate {
  const factory MemberUpdate({
    required String userId,
    required UserRole role,
    required bool isActive,
  }) = _MemberUpdate;
}
