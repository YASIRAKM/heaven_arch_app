import 'package:heavens_architecture/core/session/user_role.dart';

/// What the signed-in role may try in Bills review, from the `Access`
/// column of `docs/api/endpoints.md` §6.3. A usability aid only: the API
/// enforces. No session or an unknown role is read-only.
final class BillsPermissions {
  const BillsPermissions(this.role);

  final UserRole? role;

  /// `SiteWork` (Owner, Administrator, SiteSupervisor): edit a draft or
  /// reviewed bill, mark a draft reviewed.
  bool get canDoSiteWork => switch (role) {
    UserRole.owner || UserRole.administrator || UserRole.siteSupervisor => true,
    UserRole.viewer || UserRole.unknown || null => false,
  };

  /// `ManageOperations` (Owner, Administrator): post with the confirmed
  /// net, void (a posted bill gets reversal entries) and record returns.
  /// Approved by the user on 2026-11-19
  /// (`docs/features/materials/04-ledger-actions-and-uploads.md`).
  bool get canManage => switch (role) {
    UserRole.owner || UserRole.administrator => true,
    UserRole.siteSupervisor ||
    UserRole.viewer ||
    UserRole.unknown ||
    null => false,
  };

  /// `POST /material-bills/{id}/attachments` is `SiteWork`.
  bool get canAttach => canDoSiteWork;
}
