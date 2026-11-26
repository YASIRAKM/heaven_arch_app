import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'vendor_access.g.dart';

/// Whether the signed-in role may manage vendors and read their statements
/// and payments: Owner and Administrator (`ManageOperations` in the API).
/// No session fails closed. This only chooses what to show; the API enforces.
@riverpod
bool canManageVendors(Ref ref) => switch (ref.watch(currentUserRoleProvider)) {
  UserRole.owner || UserRole.administrator => true,
  UserRole.siteSupervisor ||
  UserRole.viewer ||
  UserRole.unknown ||
  null => false,
};
