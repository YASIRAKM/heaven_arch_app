import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/session/user_role.dart';

part 'signed_in_user.freezed.dart';

/// Who a new token pair belongs to (`AuthUserDto` inside `AuthResponse`).
/// Tokens themselves never leave the data layer.
@freezed
abstract class SignedInUser with _$SignedInUser {
  const factory SignedInUser({
    required String id,
    required String fullName,
    required String email,
    required UserRole role,
    required String businessId,
    required String businessName,
  }) = _SignedInUser;
}
