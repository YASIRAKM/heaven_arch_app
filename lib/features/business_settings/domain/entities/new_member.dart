import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/session/user_role.dart';

part 'new_member.freezed.dart';

/// Adds a member (`AddMemberRequest`).
///
/// The request's optional `Password` is never sent by this app: without it
/// the server creates a temporary password and emails it to a new user
/// (`BusinessService.AddMemberAsync`), so no one types another person's
/// credentials into the app. An existing user keeps their password.
@freezed
abstract class NewMember with _$NewMember {
  const factory NewMember({
    required String email,
    required String fullName,
    required UserRole role,
    String? phone,
  }) = _NewMember;
}
