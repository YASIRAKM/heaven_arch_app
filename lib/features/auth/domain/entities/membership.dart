import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/session/user_role.dart';

part 'membership.freezed.dart';

/// One active business the person belongs to (`MembershipDto`).
@freezed
abstract class Membership with _$Membership {
  const factory Membership({
    required String businessId,
    required String businessName,
    required UserRole role,
    required bool isDefault,
  }) = _Membership;
}
