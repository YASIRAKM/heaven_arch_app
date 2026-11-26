import 'package:heavens_architecture/core/session/user_role.dart';

/// What the signed-in role may attempt on projects, from the `Access`
/// column of `endpoints.md` §6.2. Used only to choose what to show; the API
/// enforces it. A null (no session) or unknown role gets read-only access.
final class ProjectPermissions {
  const ProjectPermissions(this.role);

  final UserRole? role;

  /// `ManageOperations`: create, edit, assignments, settlements, advances.
  bool get canManage =>
      role == UserRole.owner || role == UserRole.administrator;

  /// `OwnerOnly`: reopen a closed project.
  bool get canReopen => role == UserRole.owner;

  /// `POST /material-bills` is Owner, Admin, Supervisor: drafting a bill.
  bool get canDraftBills => canManage || role == UserRole.siteSupervisor;

  /// `POST /projects/{id}/attachments` is `SiteWork`: Owner, Admin,
  /// Supervisor (a supervisor only on an assigned project; the API checks).
  bool get canUploadPlans => canDraftBills;

  /// Settlement list and preview are `ManageOperations` reads.
  bool get canViewSettlements => canManage;
}
