import 'package:heavens_architecture/core/session/user_role.dart';

/// What the signed-in role may attempt in the cashbook. Every `/cashbook` and
/// `/cash-accounts` endpoint is `ManageOperations` (Owner, Administrator) in
/// `CashbookController.cs`. Used only to choose what to show; the API
/// enforces it. A null (no session) or unknown role may do nothing.
final class CashbookPermissions {
  const CashbookPermissions(this.role);

  final UserRole? role;

  bool get canManage =>
      role == UserRole.owner || role == UserRole.administrator;

  /// Shown beside every disabled write.
  String? get manageDisabledReason => canManage
      ? null
      : 'Only an Owner or Administrator can record cash movements.';
}
