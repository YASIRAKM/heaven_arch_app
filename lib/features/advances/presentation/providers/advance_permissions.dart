import 'package:heavens_architecture/core/session/user_role.dart';

/// What the signed-in role may attempt in Advances, from the `Access`
/// column of `endpoints.md` §6.2, §6.4 and §6.5. Used only to choose what to
/// show; the API enforces it. A null (no session) or unknown role gets the
/// least: read client receipts of assigned projects.
final class AdvancePermissions {
  const AdvancePermissions(this.role);

  final UserRole? role;

  bool get _manages => role == UserRole.owner || role == UserRole.administrator;

  /// `POST /projects/{id}/advances` is Owner, Admin.
  bool get canRecordClientReceipt => _manages;

  /// `GET /cash-accounts` is Owner, Admin.
  bool get canSeeCashAccounts => _manages;

  /// `GET /employees/{id}/advances` is Owner, Admin. Site Supervisors may
  /// list employees but not their advances (UX §8: no advance authority).
  bool get canViewEmployeeAdvances => _manages;

  /// `POST /employees/{id}/advances` and `.../cancel` are Owner, Admin.
  bool get canPayEmployeeAdvance => _manages;

  bool get canCancelEmployeeAdvance => _manages;
}
