import 'package:heavens_architecture/core/session/user_role.dart';

/// What the signed-in role may try, from the `Access` column of
/// `docs/api/endpoints.md` §6.3. A usability aid only: the API enforces.
/// No role (no session) or an unknown role gets read-only access.
final class MaterialsPermissions {
  const MaterialsPermissions(this.role);

  final UserRole? role;

  /// `SiteWork` policy: Owner, Administrator, SiteSupervisor. Creating and
  /// editing bills, review, captures and their review, reject, reprocess.
  bool get canDoSiteWork => switch (role) {
    UserRole.owner || UserRole.administrator || UserRole.siteSupervisor => true,
    UserRole.viewer || UserRole.unknown || null => false,
  };

  /// `ManageOperations` policy: Owner, Administrator. Posting, voiding,
  /// returns and confirming captures.
  bool get canManage => switch (role) {
    UserRole.owner || UserRole.administrator => true,
    UserRole.siteSupervisor ||
    UserRole.viewer ||
    UserRole.unknown ||
    null => false,
  };

  /// `POST /captures/{id}/confirm` is `ManageOperations`: confirming creates
  /// the bill and posts it to the vendor and project ledgers (approved by
  /// the user on 2026-11-19, see
  /// `docs/features/materials/04-ledger-actions-and-uploads.md`).
  bool get canConfirmCaptures => canManage;

  /// Whether a bill or capture saved by this role must name a project.
  /// `ProjectAccessService.EnsureCanAccessAsync(Guid?)` refuses a record
  /// with no project unless the caller is an Owner or Administrator (it is
  /// called by `MaterialBillService.CreateAsync`/`UpdateAsync` and
  /// `CaptureService.CheckRefsAsync`), and the list hides such records from
  /// restricted roles. So a Site Supervisor must pick an assigned project.
  bool get mustLinkProject => !canManage;

  /// `GET /captures` is `SiteWork`; viewers cannot list captures.
  bool get canReadCaptures => canDoSiteWork;
}
