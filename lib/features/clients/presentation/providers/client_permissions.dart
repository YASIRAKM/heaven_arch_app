import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'client_permissions.g.dart';

/// Whether [role] may create, edit or archive clients and add projects under
/// them: the `ManageOperations` policy (Owner, Administrator) in
/// `endpoints.md`. Unknown or missing roles fail closed. This only chooses
/// what to show; the API enforces.
bool canManageClients(UserRole? role) => switch (role) {
  UserRole.owner || UserRole.administrator => true,
  UserRole.siteSupervisor || UserRole.viewer || UserRole.unknown => false,
  null => false,
};

@riverpod
bool canManageClientsForSession(Ref ref) =>
    canManageClients(ref.watch(currentUserRoleProvider));
