import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/auth/domain/entities/business_summary.dart';
import 'package:heavens_architecture/features/auth/domain/entities/membership.dart';

part 'account.freezed.dart';

/// The signed-in person in the current business (`GET auth/me`,
/// `MeResponse`). [role] is the role in [business]; the API enforces it.
@freezed
abstract class Account with _$Account {
  const factory Account({
    required String id,
    required String fullName,
    required String email,
    required UserRole role,
    required BusinessSummary business,
    required List<Membership> memberships,
    String? phone,
  }) = _Account;
}
