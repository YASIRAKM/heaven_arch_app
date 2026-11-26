import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'current_user_role.g.dart';

/// The signed-in member's role, read by any feature for role-aware UI.
///
/// It lives in `core/` because every feature needs it and features may not
/// import each other's presentation layer. The session owner (auth wiring)
/// publishes the role here with [CurrentUserRole.update]. `null` means no
/// session is known; the shell then shows only modules every member can read
/// (fails closed, like [UserRole.unknown]).
@Riverpod(keepAlive: true)
class CurrentUserRole extends _$CurrentUserRole {
  @override
  UserRole? build() => null;

  // A plain setter would read as a field; this is a state change.
  // ignore: use_setters_to_change_properties
  void update(UserRole? role) => state = role;
}
