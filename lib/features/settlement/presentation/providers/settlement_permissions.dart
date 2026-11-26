import 'package:heavens_architecture/core/session/user_role.dart';

/// What the signed-in role may attempt in Settlement, from the policies on
/// `SettlementsController.cs` and `ProjectsController.cs:91-112`
/// (`ManageOperations` for preview, list, create, get and finalize;
/// `OwnerOnly` for reopen). Used only to choose what to show; the API
/// enforces it.
final class SettlementPermissions {
  const SettlementPermissions(this.role);

  final UserRole? role;

  bool get canManage =>
      role == UserRole.owner || role == UserRole.administrator;

  bool get canReopen => role == UserRole.owner;

  String? get startDisabledReason => canManage
      ? null
      : 'Only an Owner or Administrator can start a settlement.';

  String? get finalizeDisabledReason =>
      canManage ? null : 'Only an Owner or Administrator can finalize.';

  /// `GET /settlements/{id}/pdf` is `ManageOperations` too.
  String? get certificateDisabledReason => canManage
      ? null
      : 'Only an Owner or Administrator can download the certificate.';

  String? get reopenDisabledReason =>
      canReopen ? null : 'Only an Owner can reopen a project.';
}
